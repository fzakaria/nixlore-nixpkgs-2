From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Tue, 19 Sep 2023 06:23:04 +0000
Message-ID: <236729.rc1329627724@nixpkgs.nixlore.dev>
In-Reply-To: <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1329627724
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -89,6 +26,16 @@ in
>  
>      package = lib.mkPackageOptionMD pkgs "sanoid" {};
>  
> +    nftables.enable = mkEnableOption (lib.mdDoc ''
> +      nftables integration.

> [Whether to enable] maintaining an `nftables` set of the active `syncoid` UIDs.

Maybe also call it `.maintainUidSet` instead of `.enable`?
