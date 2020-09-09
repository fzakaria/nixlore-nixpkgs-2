From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/caddy: add support for caddy v2 (take 2)
Date: Wed, 09 Sep 2020 06:50:58 +0000
Message-ID: <97217.c689346362@nixpkgs.nixlore.dev>
In-Reply-To: <97217@nixpkgs.nixlore.dev>
References: <97217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97217#issuecomment-689346362
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of actual bugs in this PR though:

@sephii 

There's a bug introduced in this PR where we are doing a bit of hamfisted overwriting of the `tls` key in our generated configs, breaking `tls internal` settings in the config section. Here's a repro:

```nix
{pkgs, ...}: {
    services.caddy.package = pkgs.caddy;
    services.caddy.enable = true;
    services.caddy.agree = true;
    services.caddy.email = "letsencrypt@catgirl.enterprises";
    services.caddy.ca = "https://acme-staging-v02.api.letsencrypt.org/directory";
    services.caddy.config = ''
      test.catgirl.enterprises:443 {
        encode zstd gzip
        log
        tls internal
        reverse_proxy localhost:3000
      }
    '';
}
```

is making the following bad config:

```json
{
  "apps": {
    "http": {
      "servers": {
        "srv0": {
          "listen": [
            ":443"
          ],
          "routes": [
            {
              "match": [
                {
                  "host": [
                    "test.catgirl.enterprises"
                  ]
                }
              ],
              "handle": [
                {
                  "handler": "subroute",
                  "routes": [
                    {
                      "handle": [
                        {
                          "encodings": {
                            "gzip": {},
                            "zstd": {}
                          },
                          "handler": "encode"
                        },
                        {
                          "handler": "reverse_proxy",
                          "upstreams": [
                            {
                              "dial": "localhost:3000"
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              ],
              "terminal": true
            }
          ],
          "logs": {}
        }
      }
    },
    "tls": {
      "automation": {
        "policies": [
          {
            "issuer": {
              "ca": "https://acme-staging-v02.api.letsencrypt.org/directory",
              "email": "letsencrypt@catgirl.enterprises",
              "module": "acme"
            }
          }
        ]
      }
    }
  }
}
```

Compare the tls section to what caddy adapt produces for the equivalent caddyfile with the content of `config`:

```json
{
  "apps": {
    "http": {
      "servers": {
        "srv0": {
          "listen": [
            ":443"
          ],
          "routes": [
            {
              "match": [
                {
                  "host": [
                    "test.catgirl.enterprises"
                  ]
                }
              ],
              "handle": [
                {
                  "handler": "subroute",
                  "routes": [
                    {
                      "handle": [
                        {
                          "encodings": {
                            "gzip": {},
                            "zstd": {}
                          },
                          "handler": "encode"
                        },
                        {
                          "handler": "reverse_proxy",
                          "upstreams": [
                            {
                              "dial": "localhost:3000"
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              ],
              "terminal": true
            }
          ],
          "logs": {}
        }
      }
    },
    "tls": {
      "automation": {
        "policies": [
          {
            "subjects": [
              "test.catgirl.enterprises"
            ],
            "issuer": {
              "module": "internal"
            }
          }
        ]
      }
    }
  }
}
```
