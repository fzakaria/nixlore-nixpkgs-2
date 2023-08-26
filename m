From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Sat, 26 Aug 2023 18:12:13 +0000
Message-ID: <251062.rc1306501957@nixpkgs.nixlore.dev>
In-Reply-To: <251062.patch.dbb69f82c6d3@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev> <251062.patch.dbb69f82c6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#discussion_r1306501957
X-GitHub-Login: Janik-Haag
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

this is setting all the environment variables from the systemd unit isn't it? Maybe add a comment saying so if that's the case since it took me quite a while parsing what this is doing.
