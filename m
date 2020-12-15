From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Tue, 15 Dec 2020 19:30:11 +0000
Message-ID: <97883.rc543627700@nixpkgs.nixlore.dev>
In-Reply-To: <97883.patch.a142d200d0ba@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev> <97883.patch.a142d200d0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#discussion_r543627700
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -314,6 +314,18 @@ in {
> [...]
> +    filesToInstall = ["u-boot.bin"];
> +  };
> +
> +  ubootRaspberryPi4_64bit = buildUBoot {
> +    defconfig = "rpi_4_defconfig";
> +    extraMeta.platforms = ["aarch64-linux"];
> +    filesToInstall = ["u-boot.bin"];
> +  };

I was looking today at similar changes b/c this never got merged to master. I found this (unified) config file for RPi 3 & 4 (arm64 == ``aarch64``): https://github.com/u-boot/u-boot/blob/0817daa7606ec55ba551acb0208eaba33a548804/configs/rpi_arm64_defconfig. Would it be worth merging these two configurations to reduce code overhead? I know that'll make this PR take slightly longer b/c more to review, so that might be a second step.

There's also an updated UBoot for Raspberry Pi 3B+: https://github.com/u-boot/u-boot/blob/0817daa7606ec55ba551acb0208eaba33a548804/configs/rpi_3_b_plus_defconfig. Complete speculation, but might fix some of the issues tracked in #66960
