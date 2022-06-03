From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add new restic options for NixOS module
Date: Fri, 03 Jun 2022 00:19:20 +0000
Message-ID: <175965.rc888510913@nixpkgs.nixlore.dev>
In-Reply-To: <175965.rc888505372@nixpkgs.nixlore.dev>
References: <175965@nixpkgs.nixlore.dev> <175965.rc888505372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175965#discussion_r888510913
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

Also, it might be worth testing this option in the restic test as well. Perhaps maybe a separate local repository, point to it with `repositoryFile`, and test that the same way the other backup jobs get tested.
