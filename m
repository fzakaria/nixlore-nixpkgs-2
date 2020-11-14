From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRockPi4: init
Date: Sat, 14 Nov 2020 00:27:28 +0000
Message-ID: <103735.rc523299092@nixpkgs.nixlore.dev>
In-Reply-To: <103735.patch.7a5047bede8f@nixpkgs.nixlore.dev>
References: <103735@nixpkgs.nixlore.dev> <103735.patch.7a5047bede8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103735#discussion_r523299092
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -394,4 +394,15 @@ in {
> [...]
> +
> +  ubootRockPi4 = buildUBoot {
> +    defconfig = "rock-pi-4-rk3399_defconfig";
> +    extraMeta.platforms = ["aarch64-linux"];
> +    BL31 = "${armTrustedFirmwareRK3399}/bl31.elf";
> +    filesToInstall = [ "u-boot.itb" "idbloader.img"];
> +    postBuild = ''
> +      ./tools/mkimage -n rk3399 -T rksd -d tpl/u-boot-tpl.bin idbloader.img

Something smells fishy here. The `idbloader.img` isn't produced by that defconfig like every other rk3399 defconfig?
