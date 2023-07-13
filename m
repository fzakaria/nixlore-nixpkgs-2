From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Thu, 13 Jul 2023 07:15:56 +0000
Message-ID: <238154.c1633696415@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1633696415
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 2affd455a40a28825f356307ce5bd8fa2f202217 `gccCrossStageStatic: enable dynamic libraries, rename to gccWithoutTargetLibc` broke `pkgsCross.mingwW64.stdenv` target:

```
$ nix build --no-link github:NixOS/nixpkgs#pkgsCross.mingwW64.stdenv -L
...
x86_64-w64-mingw32-stage-static-gcc> ../../../gcc-12.3.0/libgcc/config/i386/crti.S: Assembler messages:
x86_64-w64-mingw32-stage-static-gcc> ../../../gcc-12.3.0/libgcc/config/i386/crti.S:34: Warning: .type pseudo-op used outside of .def/.endef: ignored.
x86_64-w64-mingw32-stage-static-gcc> ../../../gcc-12.3.0/libgcc/config/i386/crti.S:34: Error: junk at end of line, first unrecognized character is `_'
x86_64-w64-mingw32-stage-static-gcc> ../../../gcc-12.3.0/libgcc/config/i386/crti.S:39: Warning: .type pseudo-op used outside of .def/.endef: ignored.
x86_64-w64-mingw32-stage-static-gcc> ../../../gcc-12.3.0/libgcc/config/i386/crti.S:39: Error: junk at end of line, first unrecognized character is `_'
x86_64-w64-mingw32-stage-static-gcc> make[1]: *** [Makefile:1079: crti.o] Error 1
x86_64-w64-mingw32-stage-static-gcc> make[1]: *** Waiting for unfinished jobs....
```
