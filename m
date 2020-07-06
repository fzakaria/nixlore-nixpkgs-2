From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Mon, 06 Jul 2020 14:08:29 +0000
Message-ID: <91424.rc450246039@nixpkgs.nixlore.dev>
In-Reply-To: <91424.rc450016024@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev> <91424.rc450016024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#discussion_r450246039
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -31,6 +31,59 @@ in
> [...]
> +          example = {
> +            bwlimit = "10M";
> +            drive-use-trash = "true";
> +          };
> +        };
> +
> +        rcloneConfig = mkOption {
> +          type = with types; nullOr (attrsOf (oneOf [ str bool ]));

Yeah, I wasn't sure how to handle flags at first, so I kept going back and forth between using booleans and strings. I fixed this to use `lib.boolToString` when reading boolean values in both `rcloneConfig` and `rcloneOptions`.
