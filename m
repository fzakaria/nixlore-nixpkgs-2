From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enrich PostgreSQL ensure users and databases support
Date: Sat, 18 Feb 2023 19:02:17 +0000
Message-ID: <203474.rc1111091264@nixpkgs.nixlore.dev>
In-Reply-To: <203474.patch.8b3dfe7e4211@nixpkgs.nixlore.dev>
References: <203474@nixpkgs.nixlore.dev> <203474.patch.8b3dfe7e4211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203474#discussion_r1111091264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -123,7 +123,88 @@ in
> [...]
> +              };
> +
> +              lcCtype = mkOption {
> +                type = types.nullOr types.str;
> +                default = null;
> +                example = "sv_SE.utf8";
> +                description = lib.mdDoc ''
> +                  Character classification to use for the new database.

Does this fallback to the current environment set locale?
