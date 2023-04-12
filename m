From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Add support for PostgreSQL in database.createLocally
Date: Wed, 12 Apr 2023 19:48:35 +0000
Message-ID: <225196.rc1164571646@nixpkgs.nixlore.dev>
In-Reply-To: <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
References: <225196@nixpkgs.nixlore.dev> <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225196#discussion_r1164571646
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -352,12 +352,15 @@ in {
>        };
>        dbhost = mkOption {
>          type = types.nullOr types.str;
> -        default = "localhost";
> +        default = if cfg.database.createLocally then (if cfg.config.dbtype == "pgsql" then "/run/postgresql" else "localhost") else null;

we should add a TODO to unify everything behind UNIX socket auth if we use local dbs.
