From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add new restic options for NixOS module
Date: Fri, 03 Jun 2022 00:03:16 +0000
Message-ID: <175965.rc888505372@nixpkgs.nixlore.dev>
In-Reply-To: <175965.patch.d9e3b1fafe3c@nixpkgs.nixlore.dev>
References: <175965@nixpkgs.nixlore.dev> <175965.patch.d9e3b1fafe3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175965#discussion_r888505372
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -96,13 +96,22 @@ in
> [...]
>            example = "sftp:backup@192.168.1.100:/backups/${name}";
>          };
>  
> +        repositoryFile = mkOption {
> +          type = with types; nullOr path;
> +          default = null;
> +          description = ''
> +            Path to the file the repository location to backup to.

This sounds unclear to me. Is the file content supposed to contain the repository location?

If so, just to make it clear:
```suggestion
            Path to the file containing the repository location to backup to.
```
