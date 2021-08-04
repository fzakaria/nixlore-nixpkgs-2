From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos postgresql-backup: add `compression` option
Date: Wed, 04 Aug 2021 13:08:35 +0000
Message-ID: <132593.rc682598738@nixpkgs.nixlore.dev>
In-Reply-To: <132593.patch.bcc7a902d585@nixpkgs.nixlore.dev>
References: <132593@nixpkgs.nixlore.dev> <132593.patch.bcc7a902d585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132593#discussion_r682598738
X-GitHub-Login: roberth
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

This doesn't replace the old previous file if `compression` has changed since the last run, which is a space leak and a privacy liability.
