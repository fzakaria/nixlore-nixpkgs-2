From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: add global and per-dataset permissions options
Date: Fri, 13 Aug 2021 21:37:20 +0000
Message-ID: <133716.rc688792361@nixpkgs.nixlore.dev>
In-Reply-To: <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
References: <133716@nixpkgs.nixlore.dev> <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133716#discussion_r688792361
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -79,6 +79,29 @@ in
> [...]
> +        for available permissions.
> +      '';
> +    };
> +
> +    targetAllow = mkOption {
> +      type = types.listOf types.str;
> +      default = [ "create" "mount" "receive" "rollback" ];
> +      example = [ "change-key" "compression" "create" "mount" "mountpoint" "receive" "rollback" ];

Considering how hard it was to debug the missing `change-key` I'd be in favor of having it in the default list (maybe with a comment explaining this is needed when using encrypted datasets and some options like `zfs send -R` / `zfs receive -F`), maybe the others permissions should be included too if your own setup does not work without them.
The example could then just be a more restricted list of permissions.
Also, the `description` could stress that this is only for **local** datasets (ie. when pulling), and that remote datasets (ie. when pushing) will have to allow needed permissions to the SSH user used by `syncoid` if it's not `root`. Maybe the options should even be renamed  `localSourceAllow`/`localTargetAllow` to make this crystal clear.
