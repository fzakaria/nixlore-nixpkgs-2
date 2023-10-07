From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 07 Oct 2023 03:37:58 +0000
Message-ID: <236729.rc1349453616@nixpkgs.nixlore.dev>
In-Reply-To: <236729.rc1329630660@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.rc1329630660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1349453616
X-GitHub-Login: NiklasGollenstede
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

Yes, unfortunately it is possible to get stuck in multiple different situations in which aborts or partial resets are required to recover, and ZFS demands the `destroy` permission to do that.

Instead of giving the remote user the `destroy` permission, though, I think it is a much safer, if more complicated, approach to have a local service periodically reset any datasets that are stuck.
Here is my Implementation of that:
https://github.com/NiklasGollenstede/nix-wiplib/tree/master/modules/services/zfs/utils/reset-recv.sh
