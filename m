From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeglut: pull upstream fix for -fno-common compiler
Date: Sun, 12 Sep 2021 10:06:11 +0000
Message-ID: <137506.c917604940@nixpkgs.nixlore.dev>
In-Reply-To: <137506@nixpkgs.nixlore.dev>
References: <137506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137506#issuecomment-917604940
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> freeglut builds in master. Why do we need this?

It does not if we use toolchain that uses `fno-common`. That would be unpatched `gcc` with a change @prusnak mentioned above or vanilla `clang-12` from master:

```
$ nix-build -E 'with import ./. {}; freeglut.override { stdenv = clang12Stdenv; }'
...
[ 32%] Linking C executable bin/Lorenz_static
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: lib/libglut.a(fg_gl2.c.o):(.bss+0x10): multiple definition of `fghBindBuffer'; lib/libglut.a(fg_window.c.o):(.bss+0x10): first defined here
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: lib/libglut.a(fg_gl2.c.o):(.bss+0x18): multiple definition of `fghBufferData'; lib/libglut.a(fg_window.c.o):(.bss+0x18): first defined here
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: lib/libglut.a(fg_gl2.c.o):(.bss+0x8): multiple definition of `fghDeleteBuffers'; lib/libglut.a(fg_window.c.o):(.bss+0x8): first defined here
...
```
