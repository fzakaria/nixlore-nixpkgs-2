From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Fri, 23 Oct 2020 16:16:26 +0000
Message-ID: <101454.rc510994563@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.e219927eb74e@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.e219927eb74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r510994563
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -179,50 +181,113 @@ in {
> [...]
>          fip.bin
> -      cat '${firmwareBlobs}/gxb/bl2.package' fip.bin > boot_new.bin
> -      '${buildPackages.meson-tools}/bin/amlbootsig' boot_new.bin u-boot.img
> -      dd if=u-boot.img of=u-boot.gxbb bs=512 skip=96
> +      ${firmwareOdroidC2}/fip_create --dump fip.bin
> +
> +      cat ${firmwareOdroidC2}/bl2.package fip.bin > boot_new.bin
> +      ${firmwareOdroidC2}/aml_encrypt_gxb --bootsig \

Same here. `amlbootsig` is an open source re-implementation of this tool.
