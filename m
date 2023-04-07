From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Add support for PostgreSQL in database.createLocally
Date: Fri, 07 Apr 2023 19:31:46 +0000
Message-ID: <225196.rc1160918285@nixpkgs.nixlore.dev>
In-Reply-To: <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
References: <225196@nixpkgs.nixlore.dev> <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225196#discussion_r1160918285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1003,22 +997,30 @@ in {
> [...]
> -        initialScript = pkgs.writeText "mysql-init" ''
> -          CREATE USER '${cfg.config.dbname}'@'localhost' IDENTIFIED BY '${builtins.readFile( cfg.config.dbpassFile )}';
> -          CREATE DATABASE IF NOT EXISTS ${cfg.config.dbname};
> -          GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER,
> -            CREATE TEMPORARY TABLES ON ${cfg.config.dbname}.* TO '${cfg.config.dbuser}'@'localhost'
> -            IDENTIFIED BY '${builtins.readFile( cfg.config.dbpassFile )}';
> -          FLUSH privileges;
> -        '';

Please clean this up in a separate PR.
