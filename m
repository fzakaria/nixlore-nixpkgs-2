From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Add rfc42 settings option
Date: Mon, 21 Aug 2023 17:40:02 +0000
Message-ID: <244626.rc1300449362@nixpkgs.nixlore.dev>
In-Reply-To: <244626.patch.c01874615be3@nixpkgs.nixlore.dev>
References: <244626@nixpkgs.nixlore.dev> <244626.patch.c01874615be3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244626#discussion_r1300449362
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
> @@ -50,6 +50,30 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> +                        }
> +                      ];
> +                    }
> +                  ];
> +                };
> +              };
> +            };
> +          };

```suggestion
          apps.http.servers.default = {
            listen = [ ":80" ];
            routes = [{
              handle = [{
                body = "hello world";
                handler = "static_response";
                status_code = 200;
              }];
            }];
          };
```
