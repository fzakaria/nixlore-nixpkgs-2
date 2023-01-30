From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: allow symlink into when checking for `/prepare-root`
Date: Mon, 30 Jan 2023 03:39:33 +0000
Message-ID: <210505.rc1090148525@nixpkgs.nixlore.dev>
In-Reply-To: <210505.rc1089666109@nixpkgs.nixlore.dev>
References: <210505@nixpkgs.nixlore.dev> <210505.rc1089666109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210505#discussion_r1090148525
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -493,7 +493,7 @@ in {
>  
>            # If we are not booting a NixOS closure (e.g. init=/bin/sh),
>            # we don't know what root to prepare so we don't do anything
> -          if ! [ -x "/sysroot$closure/prepare-root" ]; then
> +          if ! [ -x "/sysroot$(readlink "/sysroot$closure/prepare-root" || echo "$closure/prepare-root")" ]; then

Believe me that was the first thing I tried, I also had no luck with `realpath` (`realpath --relative-base=/sysroot /sysroot$closure` gets us close but may or may not start with a `/`, `realpath $(realpath --relative-base=/sysroot /sysroot/$closure)` may have worked, but I liked that less). It would have been nice to just use a command and not need any logic alongside it.
