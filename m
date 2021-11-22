From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Mon, 22 Nov 2021 06:50:59 +0000
Message-ID: <145506.c975180818@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-975180818
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] @mirrexagon: are both of your boards v2? On the pine64 forum [1], [2] some people say that on the v2 version RAM instabilities are a known hardware issue.

Yep, both are v2.

---

> Quoting from one of the threads:
>
> > Only distro that dont segfault during compiling is ayufans ubu from his repo
>
> It would be interesting to figure out which RAM training is cargo-culted there.

On this, I tried quickly poking around Ayufan's U-Boot repos. In the vendor-fork-based U-Boot there is [this](https://github.com/ayufan-rock64/linux-u-boot/blob/rockchip-master/dev-ayufan/boards.mk#L4):

```makefile
ifeq (rock64,$(BOARD_TARGET))

UBOOT_DEFCONFIG ?= rock64-rk3328_defconfig
UBOOT_TPL ?= tmp/rkbin/rk33/rk3328_ddr_786MHz_v1.13.bin
BL31 ?= tmp/rkbin/rk33/rk3328_bl31_v1.39.bin
BOARD_CHIP ?= rk3328
```

But in the latest upstream-based U-Boot [1] which seems to be used in the latest Linux image builds [2] doesn't specify this. It has a `LOADER_BIN ?= tmp/rkbin/rk33/rk3328_loader_ddr333_v1.08.244.bin` but it looks like that's just related to loading stuff in maskrom mode. So maybe it's using the upstream U-Boot RAM training?

I was looking for a sign that Ayufan was using 333 MHz training, but I haven't seen it yet.

I also noticed that (what I assume is) upstream rkbin only has 333 MHz and 400 MHz binaries for the RK3328 [3], and I can't find any 786 MHz ones in commit history. The RK3328 binaries are also up to v1.17. Ayufan's rkbin repo only has up to v1.13 [4], and the forum user was using v1.16.

---

> [...]
> To recap:
>
> - Default build should use whatever mainline does
> - Provide additional build (or params?) for v2 boards to use proprietary 333MHz training. (Assuming it helps)
>
>We already have the first point done (here, rebased in the other PR). The other would need to be tested, if anyone's up to it.

I'll test with the 333 MHz training when I can. I'll pull the latest v1.17 binary from upstream rkbin, unless there's a reason to try a different version.

---

[1] https://github.com/ayufan-rock64/linux-mainline-u-boot/releases/tag/2021.07-ayufan-2019-ga679a8ce
[2] https://github.com/ayufan-rock64/linux-build/blob/0.11.2/Makefile.latest.mk#L1
[3] https://github.com/rockchip-linux/rkbin/tree/master/bin/rk33
[4] https://github.com/ayufan-rock64/rkbin/tree/master/rk33
