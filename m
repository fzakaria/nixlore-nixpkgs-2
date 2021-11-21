From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cernlib: fix for gfortran10
Date: Sun, 21 Nov 2021 20:52:40 +0000
Message-ID: <146924.c974893939@nixpkgs.nixlore.dev>
In-Reply-To: <146924@nixpkgs.nixlore.dev>
References: <146924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146924#issuecomment-974893939
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work for you? I tried the following `nixpkgs/master` and it still fails the same with and without this change:

```
$ nix build --impure --expr 'with import ./. {}; cernlib.override { gfortran = gfortran10; }'
error: builder for '/nix/store/3fpggyljvvx4697msnqdbd2z2zadmj6z-cernlib-2006.drv' failed with exit code 2;
       last 10 log lines:
       >    40 |       DATA         IPATT/X'0123CDEF'/
       >       |                           1
       > Error: Hexadecimal constant at (1) uses nonstandard X instead of Z [see '-fno-allow-invalid-boz']
       > make[3]: *** [Makefile:221: archive/xzctof.o] Error 1
       > make[3]: Leaving directory '/build/2006/build/packlib/cspack/xz'
       > make[2]: *** [Makefile:386: xz/archive/objects.list] Error 2
       > make[2]: Leaving directory '/build/2006/build/packlib/cspack'
       > make[1]: *** [Makefile:385: cspack/archive/objects.list] Error 2
       > make[1]: Leaving directory '/build/2006/build/packlib'
       > make: *** [Makefile:290: install.lib] Error 2
       For full logs, run 'nix log /nix/store/3fpggyljvvx4697msnqdbd2z2zadmj6z-cernlib-2006.drv'.
 ```
