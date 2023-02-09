From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Thu, 09 Feb 2023 17:05:17 +0000
Message-ID: <208269.rc1101775641@nixpkgs.nixlore.dev>
In-Reply-To: <208269.patch.14b77582da46@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev> <208269.patch.14b77582da46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#discussion_r1101775641
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -155,27 +158,54 @@ let
> [...]
> -      + " " + (optionalString (!excludeChecks)
> -        ("0 " + (if skipCheck fs then "0" else if fs.mountPoint == "/" then "1" else "2")))
> +      + " 0 " + (if skipCheck fs then "0" else if fs.mountPoint == "/" then "1" else "2")
>        + "\n"
>      ) fstabFileSystems;
>  
>      initrdFstab = pkgs.writeText "initrd-fstab" (makeFstabEntries (filter utils.fsNeededForBoot fileSystems) {
>        rootPrefix = "/sysroot";

Can't we just get rid of `rootPrefix` entirely now if we're using `SYSTEMD_SYSROOT_FSTAB`? Since it'll canonicalize all entries anyway under `/sysroot` with that and we won't need to handle bind mounts specially anymore
