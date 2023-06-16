From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Fri, 16 Jun 2023 22:05:57 +0000
Message-ID: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best reviewed one commit at a time.

##### Motivation

1. Fix a serious bug in our `pkgsCross` bootstrap: https://github.com/NixOS/nixpkgs/pull/240484.  This is the reason for the backport request.
   a. Also: Closes #40797

2. Make our cross-compiler bootstrap look more like our `stdenv` bootstrap, as a step towards unifying them.

##### Summary

This PR allows `gccCrossStageStatic` to build dynamically-linked libraries.  Since is no longer restricted to building static libraries its name is no longer appropriate, and this PR also renames it to the more-accurate `gccWithoutTargetLibc`.

##### Detailed description of changes

By default, you can't build a gcc that knows how to create dynamic libraries unless you have already built the targetPlatform libc.

Because of this, our gcc cross-compiler is built in three stages:

  1. Build a cross-compiler (gccCrossStageStatic) that can build         only static libraries.

  2. Use gccCrossStageStatic to compile the targetPlatform `libc.a`.

  5. Use the targetPlatform `libc.a` to build a fully-capable cross         compiler.

You might notice that this pattern looks very similar to what we do with `xgcc` and `glibc` in the stdenv bootstrap.  Indeed it is!  I would like to work towards getting the existing stdenv bootstrap to handle cross compilers as well.  However we don't want to cripple `stdenv.xgcc` by taking away its ability to build dynamic libraries.

It turns out that the only thing gcc needs the targetPlatform libc for is to emit a DT_NEEDED for `-lc` into `libgcc.so`.  That's it! And since we don't use `gccCrossStageStatic` to build anything other than libc, it's safe to omit the `DT_NEEDED` because that `libgcc` will never be loaded by anything other than `libc`.  So `libc` will already be in the process's address space.

Other people have noticed this; crosstool-ng has been using this approach for a very long time:

https://github.com/crosstool-ng/crosstool-ng/blob/36ad0b17a732aaffe4701d5d8d410d6e3e3abba9/scripts/build/cc/gcc.sh#L638-L640

Closes #240484

Closes #240435

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64le-linux
  - [x] aarch64-linux (cross from x86_64-linux)
  - [x] mips64el-linuxabi64 (cross from x86_64-linux)
  - [x] mips64el-linuxabin32 (cross from x86_64-linux)
  - [x] arm-eabi `gcc6` (cross from x86_64-linux)
- Built to test gcc versions
  - `pkgsCross.aarch64-multiplatform`
  - [x] `.pkgsBuildTarget.gcc48`
  - [x] `.pkgsBuildTarget.gcc49`
  - [x] `.pkgsBuildTarget.gcc6`
  - [x] `.pkgsBuildTarget.gcc7`
  - [x] `.pkgsBuildTarget.gcc8`
  - [x] `.pkgsBuildTarget.gcc9`
  - [x] `.pkgsBuildTarget.gcc10`
  - [x] `.pkgsBuildTarget.gcc11`
  - [x] `.pkgsBuildTarget.gcc12`
  - [x] `.pkgsBuildTarget.gcc13`
- Tested complete userspace rebuild on platform(s):
  - [x] powerpc64le-linux
  - [x] aarch64-linux (cross from x86_64-linux)
  - [x] mips64el-linuxabi64+mips64el-linuxabin32 (mixed) (cross from x86_64-linux)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238154
base-commit: 931b8a4979df477c0baffc2544f593d7a9b32dcb
