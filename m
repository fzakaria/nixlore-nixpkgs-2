From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Sat, 26 Aug 2023 18:15:13 +0000
Message-ID: <251062.rc1306502195@nixpkgs.nixlore.dev>
In-Reply-To: <251062.rc1303932137@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev> <251062.rc1303932137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#discussion_r1306502195
X-GitHub-Login: Janik-Haag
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

> Thus, maybe we can replace the %C specifier in the systemd unit by /var/cache/ and then drop this special case?

Sounds reasonable, but I think currently is also fine since it's very unlikely to change.
