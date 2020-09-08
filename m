From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/caddy: add support for caddy v2 (take 2)
Date: Tue, 08 Sep 2020 06:53:18 +0000
Message-ID: <97217.c688658299@nixpkgs.nixlore.dev>
In-Reply-To: <97217@nixpkgs.nixlore.dev>
References: <97217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97217#issuecomment-688658299
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, the issue is that Nix doesn't recognize paths in a configuration file as being inputs. `caddy-config.json` looks like this:

```json
{
    "apps": {
        "http": {
            "servers": {
                "srv0": {
                    "automatic_https": {
                        "skip": [
                            "localhost"
                        ]
                    },
                    "listen": [
                        ":80"
                    ],
                    "routes": [
                        {
                            "handle": [
                                {
                                    "handler": "subroute",
                                    "routes": [
                                        {
                                            "handle": [
                                                {
                                                    "handler": "vars",
                                                    "root": "/nix/store/496k1zx0li2mp94xnydn2smk1gbybw2n-testdir"
                                                },
                                                {
                                                    "encodings": {
                                                        "gzip": {}
                                                    },
                                                    "handler": "encode"
                                                },
                                                {
                                                    "handler": "file_server",
                                                    "hide": [
                                                        "/nix/store/69yh559dagwrhfa8bahpm9v99sd2qkg8-Caddyfile"
                                                    ]
                                                }
                                            ]
                                        }
                                    ]
                                }
                            ],
                            "match": [
                                {
                                    "host": [
                                        "localhost"
                                    ]
                                }
                            ],
                            "terminal": true
                        }
                    ]
                }
            }
        },
        "tls": {
            "automation": {
                "policies": [
                    {
                        "issuer": {
                            "ca": "https://acme-v02.api.letsencrypt.org/directory",
                            "email": "",
                            "module": "acme"
                        }
                    }
                ]
            }
        }
    }
}
```

Neither `/nix/store/496k1zx0li2mp94xnydn2smk1gbybw2n-testdir` nor `/nix/store/69yh559dagwrhfa8bahpm9v99sd2qkg8-Caddyfile` actually exist on a virtual machine.

This likely occurs due to `importJSON` here. Merging JSON files should likely be done as a derivation (probably using `jq`), not from Nix language.

```nix
  adaptedConfig = importJSON (pkgs.runCommand "caddy-config-adapted.json" { } ''
    ${cfg.package}/bin/caddy adapt \
      --config ${configFile} --adapter ${cfg.adapter} > $out
  '');
  configJSON = pkgs.writeText "caddy-config.json" (builtins.toJSON
    (recursiveUpdate adaptedConfig tlsConfig));
```
