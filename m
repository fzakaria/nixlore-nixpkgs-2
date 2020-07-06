From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Mon, 06 Jul 2020 06:48:51 +0000
Message-ID: <91424.rc450015345@nixpkgs.nixlore.dev>
In-Reply-To: <91424.patch.7dd656a037fa@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev> <91424.patch.7dd656a037fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#discussion_r450015345
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -170,11 +223,22 @@ in
>              ( resticCmd + " forget --prune " + (concatStringsSep " " backup.pruneOpts) )
>              ( resticCmd + " check" )
>            ];
> +          # Helper functions for rclone remotes
> +          isRcloneRemote = hasPrefix "rclone:";

This is not used anywhere?
