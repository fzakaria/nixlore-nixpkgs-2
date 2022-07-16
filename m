From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.22.3 -> 0.23.0
Date: Sat, 16 Jul 2022 15:03:28 +0000
Message-ID: <181168.c1186213720@nixpkgs.nixlore.dev>
In-Reply-To: <181168@nixpkgs.nixlore.dev>
References: <181168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181168#issuecomment-1186213720
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an odd config validation failure at build time since this change:

```
 '/nix/store/1bd74jllwzd7c34jakkyq6p2d82yxmax-validate-vector-conf.drv' failed with exit code 78;
       last 4 log lines:
       > Failed to load ["/nix/store/nq6bmwzy8yyl1wzdlxlqg1nx0wmrzbs8-vector.toml"]
       > --------------------------------------------------------------------------
       > x unknown variant `http`, expected `unit_test` for key `sinks.logtail`
```

My `services.vector.settings` is unchanged, and the `.toml` file that it generates is identical to previous versions' generated configuration. I don't see anything in the Vector 0.23 release notes that seems relevant.

FYI, the full config is:

```nix
        services.vector = {
          enable = true;
          journaldAccess = true;
          settings = {
            sources = {
              journald = {
                type = "journald";
                since_now = true;
              };
            };
            transforms = {
              logtail_transform = {
                type = "remap";
                inputs = [
                  "*"
                ];
                source = ''
                  .dt = del(.timestamp)
                '';
              };
            };
            sinks = {
              logtail = {
                type = "http";
                inputs = [
                  "logtail_transform"
                ];
                uri = "https://in.logtail.com/";
                encoding.codec = "json";
                auth = {
                  strategy = "bearer";
                  token = "\${LOGTAIL_VECTOR_AUTH_TOKEN}";
                };
              };
            };
          };
        };
```
