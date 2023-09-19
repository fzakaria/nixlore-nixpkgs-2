From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Tue, 19 Sep 2023 22:19:22 +0000
Message-ID: <236729.rc1330761853@nixpkgs.nixlore.dev>
In-Reply-To: <236729.rc1329630660@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.rc1329630660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1330761853
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -138,21 +67,19 @@ in
> [...]
>          for available permissions.
>        '';
>      };
> 
>      localTargetAllow = mkOption {
>        type = types.listOf types.str;
> -      default = [ "change-key" "compression" "create" "mount" "mountpoint" "receive" "rollback" ];
> +      default = [ "change-key" "compression" "create" "destroy" "mount" "mountpoint" "receive" "rollback" ];

There is an existing discussion of this change in https://github.com/NixOS/nixpkgs/issues/216614, and I don't think anyone has brought up this point. I've always been wary of the destroy permission as well, but I had previously thought it was mostly harmless in `localTargetAllow` because I hadn't considered the pull backup case.

The main argument for making it part of the defaults is that syncoid's default configuration (without `--no-sync-snap`) has to destroy a snapshot each time it runs.
