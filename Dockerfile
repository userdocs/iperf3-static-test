FROM alpine:latest@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS builder

ARG ARCH="amd64"
ARG REPO="userdocs/iperf3-static"
# latest/download or download/<tag>
ARG RELEASE_PATH="latest/download"
# Optional: the expected sha256 of the binary
ARG SHA256=""

# Add metadata labels for easy parsing
LABEL org.opencontainers.image.base.name="alpine:latest" \
      org.opencontainers.image.base.id="alpine" \
      org.opencontainers.image.base.codename="latest" \
      org.opencontainers.image.title="iperf3-static" \
      org.opencontainers.image.description="statically linked iperf3 linux binaries built on Alpine Linux" \
      org.opencontainers.image.source="https://github.com/userdocs/iperf3-static" \
      org.opencontainers.image.url="https://github.com/userdocs/iperf3-static" \
      org.opencontainers.image.documentation="https://github.com/userdocs/iperf3-static/blob/master/README.md" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="userdocs"

RUN apk update \
	&& apk upgrade \
	&& apk add sudo \
	&& adduser -Ds /bin/bash -u 1000 username \
	&& printf '%s' 'username ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/github

ADD --chown=username:username --chmod=700 "https://github.com/${REPO}/releases/${RELEASE_PATH}/iperf3-${ARCH}" /usr/local/bin/iperf3

RUN if [ -n "${SHA256}" ]; then printf '%s  %s\n' "${SHA256}" /usr/local/bin/iperf3 | sha256sum -c -; fi

USER username

WORKDIR /home/username
