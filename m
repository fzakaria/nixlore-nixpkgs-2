From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/backups/restic: handle cases when both dynamicFileFrom and paths are set
Date: Wed, 16 Aug 2023 09:28:41 +0000
Message-ID: <212087.rc1295630210@nixpkgs.nixlore.dev>
In-Reply-To: <212087.rc1159919712@nixpkgs.nixlore.dev>
References: <212087@nixpkgs.nixlore.dev> <212087.rc1159919712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212087#discussion_r1295630210
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -113,8 +113,10 @@ in
> [...]
> +          # This is nullable for legacy reasons only. We should consider making it a pure listOf
> +          # after some time has passed since this comment was added.
>            type = types.nullOr (types.listOf types.str);
> -          default = null;
> +          default = [ ];
>            description = lib.mdDoc ''
>              Which paths to backup.  If null or an empty array, no
>              backup command will be run.  This can be used to create a

Done.
