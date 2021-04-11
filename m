From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 13:33:36 +0000
Message-ID: <119110.rc611189595@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611189595
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,357 @@
> [...]
> +
> +    services.postgresql = lib.mkIf databaseActuallyCreateLocally {
> +      enable = true;
> +      ensureUsers = [{
> +        name = cfg.database.user;
> +        ensurePermissions = { "DATABASE ${cfg.database.name}" = "ALL PRIVILEGES"; };
> +      }];
> +      ensureDatabases = [ cfg.database.name ];

According to the [documentation](https://docs.joinpeertube.org/install-any-os) you should create a database with UTF8 encoding and [template0](https://www.postgresql.org/docs/current/manage-ag-templatedbs.html) as template database. The [default template database is template1](https://www.postgresql.org/docs/current/manage-ag-templatedbs.html) and the [default encoding is locale-specific](https://www.postgresql.org/docs/current/app-initdb.html).
So I think this should not be done like that. What about adding the following to the peertube-init-db service so everything is at one place and easily changeable (may need some adjustments - didn't test it):
```nix
{
        script = let
          psqlSetupCommands = pkgs.writeText "peertube-init.sql" ''
            SELECT 'CREATE USER "${cfg.database.user}"' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = '${cfg.database.user}')\gexec
            SELECT 'CREATE DATABASE "${cfg.database.name}" OWNER "${cfg.database.user}" TEMPLATE template0 ENCODING UTF8' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '${cfg.database.name}')\gexec
            \c '${cfg.database.name}'
            CREATE EXTENSION IF NOT EXISTS pg_trgm;
            CREATE EXTENSION IF NOT EXISTS unaccent;
          '';
        in "${config.services.postgresql.package}/bin/psql -f ${psqlSetupCommands}";
}
```
