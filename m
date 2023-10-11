From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: fix start with latest systemd
Date: Wed, 11 Oct 2023 08:34:40 +0000
Message-ID: <259056.rc1354410341@nixpkgs.nixlore.dev>
In-Reply-To: <259056.patch.65209cbc21ee@nixpkgs.nixlore.dev>
References: <259056@nixpkgs.nixlore.dev> <259056.patch.65209cbc21ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259056#discussion_r1354410341
X-GitHub-Login: Atemu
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

Nit: This pattern is a bit odd, why not just a rec attrset?
