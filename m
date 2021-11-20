From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Sat, 20 Nov 2021 06:38:14 +0000
Message-ID: <145506.c974604297@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-974604297
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on hardware and it looks good!

I can boot a lightly-modified generic Aarch64 image using U-Boot from this branch on a 2 GB and a 4 GB Rock64. I get to login, automatic login works, and I get a working shell. Nothing seems off poking around for a minute.

Steps I took:
- Built U-Boot from this branch (cross compilation via `pkgsCross.aarch64-multiplatform`).
- Took a generic Aarch64 image (https://hydra.nixos.org/build/158402880) and wrote it to an SD card.
- Used `fdisk` to remove the first partition because we are putting U-Boot there instead.
- Wrote `idbloader.img` to sector 64 and `u-boot.itb` to sector 16384.
- Mounted the root partition and edited `boot/extlinux/extlinux.conf` to get console output - replace `console=ttyS0,115200n8` with `console=ttyS2,1500000n8`.
- Put the SD card in the Rock64 and power it up.
- Confirm that U-Boot TPL is running instead of the vendor blob from the serial output.
