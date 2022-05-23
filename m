From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Mon, 23 May 2022 19:09:23 +0000
Message-ID: <137877.c1135040760@nixpkgs.nixlore.dev>
In-Reply-To: <137877@nixpkgs.nixlore.dev>
References: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877#issuecomment-1135040760
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I build `pkgsCross.aarch64-multiplatform.stdenv` on darwin, I get this error as expected in `aarch64-unknown-linux-gnu-stage-final-gcc-debug-11.2.0`. But interestingly enough, if I build `pkgsCross.aarch64-multiplatform.pkgsLLVM.stdenv`, I see that it *does still build* a version of `aarch64-unknown-linux-gnu-stage-final-gcc-debug-11.2.0`, but this one succeeds, and indeed so does the `stdenv` derivation. Seems you can in fact build a cross toolchain for Linux on Darwin if you use an LLVM toolchain, despite an intermediary GCC (that seems to only be used for building `glibc` I think). In fact I can even build `hello` in this package set. However when running that `hello` binary on an `aarch64-linux` machine, I get this:

```
Inconsistency detected by ld.so: get-dynamic-info.h: 126: elf_get_dynamic_info: Assertion `info[DT_RUNPATH] == NULL' failed!
```
