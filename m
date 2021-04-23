From: "rastertail" <rastertail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Fri, 23 Apr 2021 04:24:09 +0000
Message-ID: <101651.c825375584@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-825375584
X-GitHub-Login: rastertail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta To be completely honest, I'm not totally sure what I'm doing makes any sense, so take this with a grain of salt: What I [think I] am doing right now is building a NixOS image that will be detected by U-Boot where I have built an OpenSBI+U-Boot firmware image following [these](https://github.com/riscv/opensbi/blob/master/docs/platform/qemu_virt.md) and [these](https://github.com/u-boot/u-boot/blob/master/doc/board/emulation/qemu-riscv.rst) instructions, not at all integrated into the NixOS build. Ultimately, I want to be able to run something like this (I think):
```
qemu-system-riscv64 -M virt -m 256M \
	-bios path/to/opensbi/fw_payload.elf \
	-drive file=path/to/nixos.img,format=raw,id=hd0 \
	-device virtio-blk-device,drive=hd0
```
Also, related to picking this up again, I am now running into the issues in #116207 when trying to do a fully bootstrapped build, and when just cross-compiling, I run into other random errors depending on what NixOS revision I use.
