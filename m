From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enrich PostgreSQL ensure users and databases support
Date: Sat, 18 Feb 2023 19:02:47 +0000
Message-ID: <203474.rc1111091678@nixpkgs.nixlore.dev>
In-Reply-To: <203474.patch.8b3dfe7e4211@nixpkgs.nixlore.dev>
References: <203474@nixpkgs.nixlore.dev> <203474.patch.8b3dfe7e4211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203474#discussion_r1111091678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -123,7 +123,88 @@ in
> [...]
> +                description = lib.mdDoc ''
> +                  Name of the user that should own the new database.
> +                '';
> +              };
> +
> +              template = mkOption {
> +                type = types.nullOr types.str;
> +                default = null;

What uses postgres when creating a DB? We should default to that
