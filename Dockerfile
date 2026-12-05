FROM debian:bookworm-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends libjemalloc2 \
 && rm -rf /var/lib/apt/lists/*
COPY cmake-build-wsl/redis_server /usr/local/bin/redis_server
COPY cmake-build-wsl/redis_cli    /usr/local/bin/redis_cli
RUN chmod +x /usr/local/bin/redis_server /usr/local/bin/redis_cli
COPY redis.conf /etc/redis/redis.conf
WORKDIR /data
EXPOSE 6379
ENTRYPOINT ["redis_server"]
CMD ["/etc/redis/redis.conf"]