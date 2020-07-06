From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Mon, 06 Jul 2020 14:09:54 +0000
Message-ID: <91424.rc450247083@nixpkgs.nixlore.dev>
In-Reply-To: <91424.rc450016024@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev> <91424.rc450016024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#discussion_r450247083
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

In the test, I added the `one_file_system` flag to the local remote.
