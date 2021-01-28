From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Thu, 28 Jan 2021 20:37:18 +0000
Message-ID: <111034.rc566390936@nixpkgs.nixlore.dev>
In-Reply-To: <111034.patch.3aec4fad9202@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev> <111034.patch.3aec4fad9202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#discussion_r566390936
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

See if the approach used for `ubootRock64` works here.

Really what *may* be needed is the ram training data, everything else is possibly fine with u-boot. It may be that using u-boot's SPL works.

So basically replace those three lines with:

```
cat spl/u-boot-spl.bin >> idbloader.img
```

(If it does, you'll need: `filesToInstall = [ "u-boot.itb" "idbloader.img"];`)
