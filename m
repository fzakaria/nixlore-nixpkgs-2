From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Fri, 23 Oct 2020 16:15:11 +0000
Message-ID: <101454.rc510993850@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.e219927eb74e@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.e219927eb74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r510993850
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -179,50 +181,113 @@ in {
> [...]
> +        --bl301 ${firmwareOdroidC2}/bl301.bin \
> +        --bl31 ${firmwareOdroidC2}/bl31.bin \
> +        --bl33 u-boot.bin \
>          fip.bin
> -      cat '${firmwareBlobs}/gxb/bl2.package' fip.bin > boot_new.bin
> -      '${buildPackages.meson-tools}/bin/amlbootsig' boot_new.bin u-boot.img
> -      dd if=u-boot.img of=u-boot.gxbb bs=512 skip=96
> +      ${firmwareOdroidC2}/fip_create --dump fip.bin

`fip_create` is distributed as a binary blob for x86_64 only, so we should avoid it.
