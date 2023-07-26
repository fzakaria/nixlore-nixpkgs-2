From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OrangePi r1 plus lts
Date: Wed, 26 Jul 2023 22:14:16 +0000
Message-ID: <230452.rc1275532841@nixpkgs.nixlore.dev>
In-Reply-To: <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev> <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452#discussion_r1275532841
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -366,6 +391,103 @@ in {
> [...]
> +      BL31_BLOB=${rkbin}/rk33/rk322xh_bl31_v1.44.elf
> +
> +      # see https://github.com/armbian/build/blob/420f16c7ead971f1c443314ef41d9a02473cf260/config/sources/families/include/rockchip64_common.inc#L213-L216
> +      ./tools/mkimage -n $BOOT_SOC -T rksd -d $DDR_BLOB idbloader.img
> +      cat $MINILOADER_BLOB >> idbloader.img
> +
> +      ${pkgs.ubootRockchipTools}/bin/loaderimage --pack --uboot ./u-boot-dtb.bin u-boot.img 0x200000
> +      ${pkgs.ubootRockchipTools}/bin/trust_merger --verbose --replace bl31.elf $BL31_BLOB trust.ini

Assuming a "proper" mainline-based build, it can be built like other rockchip hardware is.

Either with or without the vendor's own SPL (miniloader)

 - https://github.com/NixOS/nixpkgs/blob/9a1ae69bd30fa0ad3b1815085d4d97519aafbb1d/pkgs/misc/uboot/default.nix#L295-L300
 - https://github.com/NixOS/nixpkgs/blob/9a1ae69bd30fa0ad3b1815085d4d97519aafbb1d/pkgs/misc/uboot/default.nix#L625-L630
