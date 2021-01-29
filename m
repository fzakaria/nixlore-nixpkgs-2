From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Fri, 29 Jan 2021 22:08:48 +0000
Message-ID: <111034.rc567120524@nixpkgs.nixlore.dev>
In-Reply-To: <111034.rc566390936@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev> <111034.rc566390936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#discussion_r567120524
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -178,6 +179,35 @@ in {
> [...]
> +      license = lib.licenses.unfreeRedistributableFirmware;
> +    };
> +    filesToInstall = [ "idbloader.bin" "uboot.img" "trust.bin" ];
> +    postBuild = ''
> +      ./tools/mkimage -n rk3399 -T rksd -d ${rkbin}/share/rkbin/rk33/rk3399_ddr_800MHz_v1.24.bin idbloader.bin
> +      cat ${rkbin}/share/rkbin/rk33/rk3399_miniloader_v1.19.bin >> idbloader.bin
> +      ${rkbin}/bin/trust_merger --replace bl31.elf ${rkbin}/share/rkbin/rk33/rk3399_bl31_v1.30.elf trust.ini
> +      ${rkbin}/bin/loaderimage --pack --uboot ./u-boot-dtb.bin uboot.img

Hm, when using `miniloader` from Rockchip, I don't know what actually is going on with regard to the ATF (BL31). Not sure if that miniloader has the ATF, or if it's part of u-boot.itb. My gut feeling is that you can delete the `BL31 = ` line and it will change nothing to the output. That ATF is part of the `u-boot-spl.bin` file.
