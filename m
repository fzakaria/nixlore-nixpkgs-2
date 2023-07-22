From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sat, 22 Jul 2023 13:24:35 +0000
Message-ID: <237838.rc1271296109@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1271296109
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -42,68 +42,51 @@ services.postgresql.dataDir = "/data/postgresql";
> [...]
> -```
> +  services.postgresql = {
> +    package = pkgs.postgresql_15;
> +
> +    upgradeFrom = {
> +      package = pkgs.postgresql_13;
> +
> +      # You may specify a different location of the old data directory

This is very unfortunate. We shouldn't have to specify any of the old state.
The old version of the package can be tracked with an indirect garbage collection root symlink.
The old location needs a small change. Currently it's the user's responsibility to make the postgres major version part of the data path. This makes the old state hard to find. I think we should let the user pick the path _up to_ the versioned directory instead. That way we have a single location where we can track the current package and data directory location.

Let's define this directory to be the "database directory" (as opposed to just "data directory").
```nix
options.services.postgresql.databaseDir = mkOption {
  description = ''
    Version-independent location of the database data directories.
    Unlike `dataDir`, this value must not contain the postgresql version.
  '';
  default = "/var/lib/postgresql";
};
```

Example layout (assuming default databaseDir)
```
/var/lib/postgresql/14
/var/lib/postgresql/14/nix-postgresql -> /nix/store/...
/var/lib/postgresql/14/*           # postgresql data
/var/lib/postgresql/15
/var/lib/postgresql/15/nix-postgresql -> /nix/store/...
/var/lib/postgresql/15/*           # postgresql data
/var/lib/postgresql/current -> 14
/var/lib/postgresql/new -> 15      # only during upgrade
```

As part of server startup, a script checks that `current` points to the intended major version.
If so, starts the server and updates the `nix-postgresql` symlink
If not, performs the migration using
 - `OLD` variables are filled based on `current` symlink
 - `NEW` variables are set as desired based on the NixOS configuration
 - `new` symlink is set to the new major version
 - perform migration
 - add `nix-postgresql` symlink in `new`
 - validate and/or start (could probably start the server using the absolute location e.g. /var/lib/postgresql/15 before switching the symlink)
 - `mv new current`
 - migration done

By organizing the migration in this way, you don't have to configure the old version, which is great because that avoids mistakes and config churn, and is overall easier to use.
