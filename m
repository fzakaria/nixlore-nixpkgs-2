From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Thu, 03 Jun 2021 02:52:02 +0000
Message-ID: <101651.c853521542@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-853521542
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just submitted #125451 to add support for building an SD image for qemu-system-riscv64 with U-Boot. If you want to try it out, I have made [a pre-built image](https://github.com/zhaofengli/unmatched-nixos/releases/download/2021060200/nixos-sd-image-21.11pre-git-riscv64-linux.img.zst) which you can run with:

```
# If you have https://github.com/NixOS/nixpkgs/pull/125448
nix-build -A pkgsCross.riscv64.ubootQemuRiscv64Smode -o uboot

# Otherwise, download a prebuilt binary at https://github.com/zhaofengli/unmatched-nixos/releases/download/2021060200/y7qjgkyhxxmqc45j3nnib6y457q72kfr-uboot-qemu-riscv64_smode_defconfig-riscv64-unknown-linux-gnu-2021.04-u-boot.bin

qemu-system-riscv64 --nographic -M virt -cpu rv64 -m 1G \
    -kernel uboot/u-boot.bin \
    -device virtio-blk-device,drive=sdimage \
    -drive file=decompressed-image.img,format=raw,id=sdimage
```
