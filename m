From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2022.01 -> 2022.04
Date: Wed, 27 Apr 2022 14:17:13 +0000
Message-ID: <170564.c1111059485@nixpkgs.nixlore.dev>
In-Reply-To: <170564@nixpkgs.nixlore.dev>
References: <170564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170564#issuecomment-1111059485
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing of the cross builds:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A pkgsCross.aarch64-multiplatform.ubootOdroidC2 -A pkgsCross.armv7l-hf-multiplatform.ubootOdroidXU3 -A ubootQemuX86
[...]
/nix/store/s97s69klg1drxn9camvrmzssnhnnbqdx-uboot-odroid-c2_defconfig-aarch64-unknown-linux-gnu-2022.04
/nix/store/c96sdvm7d426wrnfwhb05mffji4k4kis-uboot-odroid-xu3_defconfig-armv7l-unknown-linux-gnueabihf-2022.04
/nix/store/ph67wkkarbv0vc399pfb85vgzsdzkz2a-uboot-qemu-x86_defconfig-2022.04
```

So it looks like U-Boot itself still cross-compiles on AArch32 and 64 just fine. Maybe there are some dependencies which don't; I didn't test every board.
