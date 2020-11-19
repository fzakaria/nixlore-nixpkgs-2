From: "supersven" <supersven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIPS cross GCC fails to build
Date: Thu, 19 Nov 2020 09:06:02 +0000
Message-ID: <103959.c730232050@nixpkgs.nixlore.dev>
In-Reply-To: <103959@nixpkgs.nixlore.dev>
References: <103959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103959#issuecomment-730232050
X-GitHub-Login: supersven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though I've updated the `binutils` version to `version = "2.35.1";` the wrapper still contains a `2.31.1` version. 🤔 

`config.log`:

```
configure:3513: $? = 0
configure:3502: /build/build/./gcc/xgcc -B/build/build/./gcc/     -v >&5
Reading specs from /build/build/./gcc/specs
COLLECT_GCC=/build/build/./gcc/xgcc
COLLECT_LTO_WRAPPER=/build/build/./gcc/lto-wrapper
Target: mipsel-linux-gnueabihf
Configured with: 
Thread model: single
gcc version 9.3.0 (GCC) 
configure:3513: $? = 0
configure:3502: /build/build/./gcc/xgcc -B/build/build/./gcc/     -V >&5
xgcc: error: unrecognized command line option '-V'
xgcc: fatal error: no input files
compilation terminated.
configure:3513: $? = 1
configure:3502: /build/build/./gcc/xgcc -B/build/build/./gcc/     -qversion >&5
xgcc: error: unrecognized command line option '-qversion'; did you mean '--version'?
xgcc: fatal error: no input files
compilation terminated.
configure:3513: $? = 1
configure:3529: /build/build/./gcc/xgcc -B/build/build/./gcc/     -o conftest    conftest.c  >&5
/nix/store/bh59g1xryhkpzycl89c2kihgwnp2xql4-mipsel-linux-gnueabihf-binutils-wrapper-2.35.1/bin/mipsel-linux-gnueabihf-as: unrecognized option '-mloongson-mmi'
configure:3532: $? = 1
configure:3745: checking for suffix of object files
configure:3767: /build/build/./gcc/xgcc -B/build/build/./gcc/     -c   conftest.c >&5
/nix/store/bh59g1xryhkpzycl89c2kihgwnp2xql4-mipsel-linux-gnueabihf-binutils-wrapper-2.35.1/bin/mipsel-linux-gnueabihf-as: unrecognized option '-mloongson-mmi'
configure:3771: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "GNU C Runtime Library"
| #define PACKAGE_TARNAME "libgcc"
| #define PACKAGE_VERSION "1.0"
| #define PACKAGE_STRING "GNU C Runtime Library 1.0"
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL "http://www.gnu.org/software/libgcc/"
| /* end confdefs.h.  */
| 
| int
| main ()
| {
| 
|   ;
|   return 0;
| }
configure:3785: error: in `/build/build/mipsel-linux-gnueabihf/libgcc':
configure:3787: error: cannot compute suffix of object files: cannot compile
See `config.log' for more details
```

```
[sven@colossus:~/src/nixpkgs]$ /nix/store/bh59g1xryhkpzycl89c2kihgwnp2xql4-mipsel-linux-gnueabihf-binutils-wrapper-2.35.1/bin/mipsel-linux-gnueabihf-as --version
GNU assembler (GNU Binutils) 2.31.1
Copyright (C) 2018 Free Software Foundation, Inc.
This program is free software; you may redistribute it under the terms of
the GNU General Public License version 3 or later.
This program has absolutely no warranty.
This assembler was configured for a target of `mipsel-linux-gnueabihf'.
```

So, using a newer `binutils` / `gas` version looks still (or again) most promising...
