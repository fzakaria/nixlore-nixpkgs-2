From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Sat, 14 Nov 2020 10:53:20 +0000
Message-ID: <101454.rc523406389@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc523300381@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc523300381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r523406389
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -179,27 +181,21 @@ in {
> [...]
>      defconfig = "odroid-c2_defconfig";
> -    extraMeta.platforms = ["aarch64-linux"];
> -    filesToInstall = ["u-boot.bin" "u-boot.gxbb" "${firmwareBlobs}/bl1.bin.hardkernel"];
> +
> +    # hack: make board able to boot from eMMC
> +    #     : wip https://groups.io/g/u-boot-amlogic/topic/meson_gxbb_regression_since/77816805
> +    preBuild = ''
> +      sed -i "388d" arch/arm/dts/meson-gxbb.dtsi

Yeah, very true. I switched this to *.patch with the relevant comments.
