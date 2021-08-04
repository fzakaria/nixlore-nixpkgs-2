From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos postgresql-backup: add `compression` option
Date: Wed, 04 Aug 2021 22:28:46 +0000
Message-ID: <132593.rc683001352@nixpkgs.nixlore.dev>
In-Reply-To: <132593.rc682598738@nixpkgs.nixlore.dev>
References: <132593@nixpkgs.nixlore.dev> <132593.rc682598738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132593#discussion_r683001352
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -7,28 +7,43 @@ let
> [...]
>          set -e -o pipefail
>  
>          umask 0077 # ensure backup is only readable by postgres user
>  
> -        if [ -e ${cfg.location}/${db}.sql.gz ]; then
> -          mv ${cfg.location}/${db}.sql.gz ${cfg.location}/${db}.prev.sql.gz
> +        if [ -e ${curFile} ]; then
> +          mv ${curFile} ${prevFile}

Updated it to remove all possible previous files before moving.
