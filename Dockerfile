FROM alpine:3.25.1

RUN \
    # Upgrade
    apk upgrade --update --no-cache && \
    #
    # Required deps
    apk add --upgrade --no-cache bash inotify-tools curl jq nano less groff xz aws-cli aws-cli-bash-completion && \
    apk add --upgrade --no-cache busybox busybox-binsh nghttp2-libs pcre2 perl python3 python3-pyc python3-pycache-pyc0 py3-cryptography py3-pip py3-urllib3 py3-urllib3-pyc ssl_client wget && \
    apk add --upgrade --no-cache -X https://dl-cdn.alpinelinux.org/alpine/edge/main sqlite-libs py3-urllib3 py3-urllib3-pyc && \
    #
    # Cleanup
    rm -rf /var/cache/apk/*
