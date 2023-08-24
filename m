From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Thu, 24 Aug 2023 13:48:30 +0000
Message-ID: <251062.rc1304361015@nixpkgs.nixlore.dev>
In-Reply-To: <251062.patch.dbb69f82c6d3@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev> <251062.patch.dbb69f82c6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#discussion_r1304361015
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -376,5 +376,21 @@ in
> [...]
> +
> +    environment.systemPackages = lib.mapAttrsToList (name: backup: let
> +      extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
> +      resticCmd = "${backup.package}/bin/restic${extraOptions}";
> +    in pkgs.writeShellScriptBin "restic-${name}" ''
> +      set -a  # automatically export variables
> +      ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
> +      ${lib.optionalString (backup.s3CredentialsFile != null) "source ${backup.s3CredentialsFile}"}

```suggestion
```
In my opinion, this line is unnecessary. `s3CredentialsFile` is already effectively deprecated with a warning on Line 290 and with the `environmentFile` getting its default from `s3CredentialsFile` for backward-compatibility reasons. Even the systemd service only checks `environmentFile` directly.

Looking further out of interest the change was made in #136032, almost two years ago.
