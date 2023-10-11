From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: fix start with latest systemd
Date: Wed, 11 Oct 2023 10:02:05 +0000
Message-ID: <259056.rc1354607610@nixpkgs.nixlore.dev>
In-Reply-To: <259056.rc1354410341@nixpkgs.nixlore.dev>
References: <259056@nixpkgs.nixlore.dev> <259056.rc1354410341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259056#discussion_r1354607610
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -2,65 +2,88 @@ import ./make-test-python.nix ({ lib, ... }: {
> [...]
> +            ensurePermissions = { "DATABASE \"paperless\"" = "ALL PRIVILEGES"; };
> +          }
> +        ];
> +      };
> +      services.paperless.extraConfig = {
> +        PAPERLESS_DBHOST = "/run/postgresql";
> +      };
> +    };

I introduced this change. `rec` is a nix antipattern that should be avoided in larger attrsets ([1](https://nix.dev/recipes/best-practices#recursive-attribute-set-rec), [2](https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293)). But I have no strong preference here.
