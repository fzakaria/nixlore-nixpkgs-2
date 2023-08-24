From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Thu, 24 Aug 2023 07:41:53 +0000
Message-ID: <251062.rc1303932137@nixpkgs.nixlore.dev>
In-Reply-To: <251062.patch.dbb69f82c6d3@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev> <251062.patch.dbb69f82c6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#discussion_r1303932137
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -376,5 +376,21 @@ in
> [...]
> +    environment.systemPackages = lib.mapAttrsToList (name: backup: let
> +      extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
> +      resticCmd = "${backup.package}/bin/restic${extraOptions}";
> +    in pkgs.writeShellScriptBin "restic-${name}" ''
> +      set -a  # automatically export variables
> +      ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
> +      ${lib.optionalString (backup.s3CredentialsFile != null) "source ${backup.s3CredentialsFile}"}
> +      RESTIC_CACHE_DIR="/var/cache/restic-backups-${name}"

For the systemd unit, the restic cache is configured as
```nix
RESTIC_CACHE_DIR = "%C/restic-backups-${name}";
```
which, accordingly to the [specifiers documentation](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Specifiers), should resolve to the very same path as we're dealing with system units.

What bothers me is that we then have both some duplicate value - which must be updated at two places - as well as a variable which might change somehow in the future, even when such a change is very unlikely due to its impact. Unfortunately I haven't found an easy way to format a systemd path specifier, which could be called.

Thus, maybe we can replace the `%C` specifier in the systemd unit by `/var/cache/` and then drop this special case?
