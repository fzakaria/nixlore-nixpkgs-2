From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux (powerpc)
Date: Tue, 04 Apr 2023 19:28:43 +0000
Message-ID: <224694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224694
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building powerpc kernels (I only tested pkgsCross.powernv, but examination of the kernel source code suggests to me that 32-bit powerpc, and well as big-endian 64-bit will be the same) is broken since https://github.com/NixOS/nixpkgs/pull/221707.  This happens because on powerpc, the kernel target we install is vmlinux, rather than any derivative of it like zImage.  The kernel build system will strip when creating such a derivative image, but because we install vmlinux directly, we get an unstripped image.  This means the kernel contains references to its build directory, which since that PR will be the $dev output.

AIUI, 64-bit POWER boots via kexec, and a zImage is a self-extracting kernel ELF image, so hopefully the fix would just be to switch the kernel target for powerpc to zImage, and things will work again, and POWER users will get smaller kernel images as a bonus.

I'm not sure about 32-bit PowerPC, but this [kernel documentation](https://www.kernel.org/doc/html/latest/powerpc/bootwrapper.html) might be helpful.

If we can't use an *Image target for any powerpc targets, there is also a target called vmlinux.strip that we could fall back to, but let's take the opportunity to evaluate whether anything else is more suitable first, when we're changing this stuff anyway.

Apart from powerpc, the only [target](https://github.com/NixOS/nixpkgs/blob/cd1e297b9327ff3242227264977e4bea2b747d81/lib/systems/platforms.nix#L407-L483) we have that uses vmlinux as its kernel target is a MIPS machine called the Fuloong 2.0.  I don't know how it boots.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224694
