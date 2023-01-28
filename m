From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: allow symlink into when checking for `/prepare-root`
Date: Sat, 28 Jan 2023 09:36:31 +0000
Message-ID: <210505.rc1089700586@nixpkgs.nixlore.dev>
In-Reply-To: <210505.rc1089666109@nixpkgs.nixlore.dev>
References: <210505@nixpkgs.nixlore.dev> <210505.rc1089666109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210505#discussion_r1089700586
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

That completely changes the behavior compared to what I have used:

`readlink -f /sysroot/[symlink]` -> `/[real]`
`readlink -f /sysroot/[real]` -> `/sr/[real]`

We would need to know if it's a symlink or not and adjust the way the path is used accordingly, which would basically amount to using `readlink ||` in an `if` statement, which I used a simpler version of.

:^)
Although on the other hand, does NixOS really need to support non-deploy-rs deployments anyway? The logic could be simpler if we can assume that it will always be a symlink
