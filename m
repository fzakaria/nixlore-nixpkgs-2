From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Sat, 26 Aug 2023 18:46:54 +0000
Message-ID: <251062.rc1306550477@nixpkgs.nixlore.dev>
In-Reply-To: <251062.patch.dbb69f82c6d3@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev> <251062.patch.dbb69f82c6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#discussion_r1306550477
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -376,5 +376,21 @@ in
> [...]
> +      set -a  # automatically export variables
> +      ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
> +      ${lib.optionalString (backup.s3CredentialsFile != null) "source ${backup.s3CredentialsFile}"}
> +      RESTIC_CACHE_DIR="/var/cache/restic-backups-${name}"
> +      ${lib.concatStringsSep "\n" (
> +        lib.mapAttrsToList (n: v: "${n}=${v}")
> +        (lib.filterAttrs (_: v: v != null) config.systemd.services."restic-backups-${name}".environment)
> +      )}

Something more like

```suggestion
      ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
        (lib.filterAttrs (_: v: v != null))
        (lib.mapAttrsToList (n: v: "${n}=${v}"))
        (lib.concatStringsSep "\n")
      ]}
```
