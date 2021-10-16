From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Sat, 16 Oct 2021 15:57:02 +0000
Message-ID: <125451.c944940110@nixpkgs.nixlore.dev>
In-Reply-To: <125451@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#issuecomment-944940110
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, finally have some time to pick RISC-V up again. I have rebased the PR and fixed the remaining issues. Now the new NixOS test works nicely.

- The x86-64 build of U-Boot with SPL does not work because the stack isn't correctly relocated and continues to sit in an awkward place that will be overwritten when the kernel is loaded ([this comment](https://github.com/u-boot/u-boot/blob/a94ab561e2f49a80d8579930e840b810ab1a1330/arch/x86/lib/spl.c#L64-L70) is a lie :sad:). Looks like this part is seldom tested but there's no real need to use the x86-64 version anyways. I've switched it to `qemu-x86_defconfig`.
- Annoyingly, the x86 zboot hand-off code for extlinux in U-Boot is broken and passes incorrect parameters. I have sent out [a patch](https://lists.denx.de/pipermail/u-boot/2021-October/463842.html) to address this.
- For the `ubootExtlinux` test, I now play some tricks with linked QCOW2 images so the test VM can mutate the SD image.
