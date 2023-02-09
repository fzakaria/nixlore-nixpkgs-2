From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Thu, 09 Feb 2023 17:34:07 +0000
Message-ID: <208269.rc1101809360@nixpkgs.nixlore.dev>
In-Reply-To: <208269.rc1101775641@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev> <208269.rc1101775641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#discussion_r1101809360
X-GitHub-Login: ElvishJerricco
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

@lilyinstarlight We still need `rootPrefix` for the `isBindMount` case a little bit above. Systemd doesn't automatically prepend `/sysroot` to anything except for the mountpoint. So stuff like a bind mount's "device" need it added anyway. It'd be cool if `fstab-generator` could do some string substitution on something like `%r` (r for root) or something so you could write your bind / overlayfs / etc. mounts just in terms of the host root fs and still have it work in initrd, but oh well.
