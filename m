From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Wed, 04 May 2022 11:51:03 +0000
Message-ID: <103909.c1117219909@nixpkgs.nixlore.dev>
In-Reply-To: <103909@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#issuecomment-1117219909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't link on aarch64-linux.

```
make[4]: Entering directory '/build/fpcbuild-3.2.0/fpcsrc/packages/fpmkunit'
/nix/store/n35z01fwkf0alzn5igg5l4phc9r8gdk6-coreutils-9.0/bin/mkdir -p units_bs/aarch64-linux
/build/fpcbuild-3.2.0/fpcsrc/compiler/ppca64 src/fpmkunit.pp  -Fu/build/fpcbuild-3.2.0/fpcsrc/rtl/units/aarch64-linux -FUunits_bs/aarch64-linux -Fu../paszlib/src -Fu../hash/src -Fi../paszlib/src  -Fi../fcl-process/src/unix -Fu../fcl-process/src -Fi../fcl-process/src/linux -Fi../fcl-process/src/dummy -Fu../libtar/src 
make[4]: Leaving directory '/build/fpcbuild-3.2.0/fpcsrc/packages/fpmkunit'
/build/fpcbuild-3.2.0/fpcsrc/compiler/ppca64 fpmake.pp  -Fu/build/fpcbuild-3.2.0/fpcsrc/packages/fpmkunit/units_bs/aarch64-linux -Fu/build/fpcbuild-3.2.0/fpcsrc/rtl/units/aarch64-linux  
/nix/store/vwsfkvn1zp4z0gznxx2r478v0rrwncpk-binutils-2.38/bin/ld: /build/fpcbuild-3.2.0/fpcsrc/rtl/units/aarch64-linux/cprt0.o: in function `_start':
(.text+0x54): undefined reference to `__libc_csu_init'
/nix/store/vwsfkvn1zp4z0gznxx2r478v0rrwncpk-binutils-2.38/bin/ld: (.text+0x58): undefined reference to `__libc_csu_init'
/nix/store/vwsfkvn1zp4z0gznxx2r478v0rrwncpk-binutils-2.38/bin/ld: (.text+0x5c): undefined reference to `__libc_csu_fini'
/nix/store/vwsfkvn1zp4z0gznxx2r478v0rrwncpk-binutils-2.38/bin/ld: (.text+0x60): undefined reference to `__libc_csu_fini'
fpmake.pp(55) Error: Error while linking
fpmake.pp(55) Fatal: There were 1 errors compiling module, stopping
Fatal: Compilation aborted
make[3]: *** [Makefile:1725: fpmake] Error 1
make[3]: Leaving directory '/build/fpcbuild-3.2.0/fpcsrc/packages'
make[2]: *** [Makefile:2681: packages_smart] Error 2
make[2]: Leaving directory '/build/fpcbuild-3.2.0/fpcsrc'
make[1]: *** [Makefile:2836: build-stamp.aarch64-linux] Error 2
make[1]: Leaving directory '/build/fpcbuild-3.2.0/fpcsrc'
make: *** [Makefile:2307: fpcsrc/build-stamp.aarch64-linux] Error 2
```
