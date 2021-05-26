From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Added support to create uboot for orangepi zero2
Date: Wed, 26 May 2021 00:07:10 +0000
Message-ID: <124440.rc639313711@nixpkgs.nixlore.dev>
In-Reply-To: <124440.patch.49edc4f58a8f@nixpkgs.nixlore.dev>
References: <124440@nixpkgs.nixlore.dev> <124440.patch.49edc4f58a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124440#discussion_r639313711
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -271,6 +271,13 @@ in {
>      filesToInstall = ["u-boot-sunxi-with-spl.bin"];
>    };
>  
> +  ubootOrangePiZero2 = buildUBoot {
> +    defconfig = "orangepi_zero2_defconfig";
> +    extraMeta.platforms = ["aarch64-linux"];
> +    BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";

Wrong TF-A in use.

```suggestion
    BL31 = "${armTrustedFirmwareAllwinnerH616}/bl31.bin";
```
