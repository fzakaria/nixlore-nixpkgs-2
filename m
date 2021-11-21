From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sun, 21 Nov 2021 04:13:44 +0000
Message-ID: <146725.c974752655@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#issuecomment-974752655
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm writing down these notes so they are recorded somewhere.

I found that upstream U-Boot explicitly dropped creating SPI images for Rockchip devices and put the information on how to do it in the documentation instead:
- https://source.denx.de/u-boot/u-boot/-/commit/f6f9affdcea058bec6004895ab427a4ecda775b2
- https://source.denx.de/u-boot/u-boot/-/commit/dd397609fc45472d78894256e1effd6902a7c12d

I think when they say

> SPI boot image creation is not
> straightforward like MMC boot image creation where former
> requires to specify tpl, spl in multimage format in mkimage,
> and later simply do a concatenate mkimaged-tpl with spl.

they mean that you can't just `mkimage` the TPL and SPL images separately and concatenate them like so:

```
./tools/mkimage -n rk3399 -T rkspi -d tpl/u-boot-tpl.bin tpl-spi.img
./tools/mkimage -n rk3399 -T rkspi -d spl/u-boot-spl.bin spl-spi.img
cat tpl-spi.img spl-spi.img > idbloader-spi.img
```

You have to do what I've currently got:

```
./tools/mkimage -n rk3399 -T rkspi -d tpl/u-boot-tpl.bin:spl/u-boot-spl.bin idbloader-spi.img
```

Seems that mkimage (specifically looking in `rkcommon.c`) treats the first one as the "init" payload and the second one as the "boot" payload, and makes sure the image header has correct sizes and offsets for both payloads, so the boot ROM knows how to fetch them.

---

I'm going to see if I can do the SPI `idbloader.img` and the combined SPI image creation in a patch we apply to U-Boot, to take advantage of the `pad_cat` thing they've got in the Makefile to presumably concatenate images, padding them to specific offsets (which is what the `u-boot-rockchip.bin` combined SD/MMC image currently does).

Or would it be preferred to just stick the necessary commands in `postBuild` in the derivation?
