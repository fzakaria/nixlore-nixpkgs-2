From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Mon, 06 Jul 2020 06:50:20 +0000
Message-ID: <91424.rc450016024@nixpkgs.nixlore.dev>
In-Reply-To: <91424.patch.7dd656a037fa@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev> <91424.patch.7dd656a037fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#discussion_r450016024
X-GitHub-Login: flokli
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

This suggests it can also be a boolean, but the description explicitly says you should assign the `"true"` string. I'd prefer if it'd be possible to assign booleans, and the code would handle converting it to string if needed (and the test making use of it).
