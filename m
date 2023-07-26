From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OrangePi r1 plus lts
Date: Wed, 26 Jul 2023 22:09:35 +0000
Message-ID: <230452.rc1275528435@nixpkgs.nixlore.dev>
In-Reply-To: <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev> <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452#discussion_r1275528435
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -366,6 +391,103 @@ in {
> [...]
> +    postBuild = ''
> +      # deduced from https://github.com/armbian/build/blob/420f16c7ead971f1c443314ef41d9a02473cf260/config/boards/orangepi-r1plus-lts.conf#L4
> +      # and https://github.com/armbian/build/blob/420f16c7ead971f1c443314ef41d9a02473cf260/config/sources/families/include/rockchip64_common.inc#L42
> +      BOOT_SOC=rk3328
> +
> +      # see https://github.com/orangepi-xunlong/orangepi-build/blob/f00cd197b4a9873f36093d4f4748b733642059a7/external/config/sources/families/include/rockchip64_common.inc#L29-L35
> +      # or rather https://github.com/armbian/build/blob/420f16c7ead971f1c443314ef41d9a02473cf260/config/sources/families/include/rockchip64_common.inc#L70-L75
> +      DDR_BLOB=${rkbin}/rk33/rk3328_ddr_333MHz_v1.16.bin

Ram training / TPL may or may not be available from mainline U-Boot.

In any case, it would have to be tested first to be sure it works compared to the blob.

So even in a follow-up relying solely on U-Boot, it would be fine to have this blob.
