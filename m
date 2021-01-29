From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Fri, 29 Jan 2021 18:51:02 +0000
Message-ID: <111034.rc567024897@nixpkgs.nixlore.dev>
In-Reply-To: <111034.rc566390936@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev> <111034.rc566390936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#discussion_r567024897
X-GitHub-Login: tmountain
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

I made a mistake in my testing. I was calling the idbloader `idbloader.bin` and when I made your suggested changes, the new idbloader was named `idbloader.img`. I was using a small shell script to run the dd commands, so the new `idbloader.img` did not get written to the device / tested when I reported that the `spl/u-boot-spl.bin` was working.

When I tested with the `spl/u-boot-spl.bin` based idbloader, I got nothing (just a black screen).

It took me a while to figure this out, but I caught it when doing a clean ("from scratch") test before submitting my revised PR. The good news is, this PR is still in a much better spot than it was. Here are my findings:

- The ATF bl31.elf works just fine.
- The upstream / unpatched u-boot code works just fine.
- The idbloader.img seems to require the proprietary rockchip blobs.

I'm happy to test further, but my revised PR reflects these changes, and I can confirm that it is working with my NanoPC-T4.
