From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] glibcCross: use a libgcc built separately from gcc
Date: Mon, 14 Aug 2023 15:23:37 +0000
Message-ID: <247900.c1677541928@nixpkgs.nixlore.dev>
In-Reply-To: <247900@nixpkgs.nixlore.dev>
References: <247900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247900#issuecomment-1677541928
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `pkgsCross.armv7l-hf-multiplatform.glibc` fails ([full build log](https://gist.githubusercontent.com/Majiir/704c3a0df4ed615ed30641cfb1b4b47e/raw/a98cf2795426151a04af0c0c927a887d24f04dc0/gistfile0.txt)):

```
       > In file included from ../../.././gcc/options.h:8,
       >                  from ../../.././gcc/tm.h:23,
       >                  from /build/gcc-12.3.0/libgcc/libgcc2.c:29:
       > /build/gcc-12.3.0/libgcc/../gcc/config/arm/arm-opts.h:29:10: fatal error: arm-isa.h: No such file or directory
       >    29 | #include "arm-isa.h"
       >       |          ^~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:501: _muldi3.o] Error 1
```

Bisect results:

- 32301623bc11 is good
- 36909cfb3d0e and 1fea17366181 fail with `infinite recursion encountered`
- 89e7eaacb38c fails with the `arm-isa.h` error above
