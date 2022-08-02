From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling rustc-1.60.0 fails (build on x86_64, target aarch64, QEMU)
Date: Tue, 02 Aug 2022 08:08:29 +0000
Message-ID: <183956.c1202158417@nixpkgs.nixlore.dev>
In-Reply-To: <183956@nixpkgs.nixlore.dev>
References: <183956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183956#issuecomment-1202158417
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like you might be confused between two different methods for building images for other platforms.

One is using QEMU to emulate native builds for the platform you're building for, and the other is cross compilation (using compilers etc. native to your build system to produce binaries for the system you're building for).

`nixpkgs.crossSystem.system` is about the latter (cross compilation), and it's likely that Nixpkgs won't do the right thing if you tell it to cross compile from one platform to that exact same platform (see also https://github.com/NixOS/nixpkgs/issues/21471).

So try _either_ using QEMU emulation (without `nixpkgs.crossSystem.system`), _or_ try cross-compiling (without QEMU emulation).  I recommend the latter, as any failures you encounter will likely be much less subtle (if something doesn't work, it will fail for reasons it's possible to understand, rather than because QEMU emulated something slightly wrong), and you won't end up with build impurities due to QEMU emulating things slightly differently to Linux on hardware.
