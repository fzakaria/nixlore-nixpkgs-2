From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxtools: 2.2.1 -> unstable-2021-12-23; tntnet: 2.2.1 -> unstable-2021-03-29
Date: Sat, 14 May 2022 16:58:48 +0000
Message-ID: <172976.c1126775490@nixpkgs.nixlore.dev>
In-Reply-To: <172976@nixpkgs.nixlore.dev>
References: <172976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172976#issuecomment-1126775490
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm fails to build for me on linux aarch64:

```
builder for '/nix/store/kxqfnbvsy6vpxmrbzcywfnz32a9nfq4s-cxxtools-unstable-2021-12-23.drv' failed with exit code 2; last 10 log lines:
  g++ -DHAVE_CONFIG_H -I. -I../src  -I../src -I../include -I../include -Wno-long-long -Wall -pedantic  -g -O2  -c -o cxxtz.o cxxtz.cpp
  /nix/store/qrw4ldkpsgbk1gzwf45qz40l43ld79z4-bash-5.1-p16/bin/bash ../libtool  --tag=CXX   --mode=link g++  -g -O2    -o cxxtz cxxtz.o ../src/libcxxtools.la -lrt  -lpthread
  libtool: link: g++ -g -O2 -o .libs/cxxtz cxxtz.o  ../src/.libs/libcxxtools.so -lssl /nix/store/w8igxmgl8snapf6kraxvc666r6c30j8x-gcc-10.3.0-lib/lib/../lib64/libstdc++.so -lm -lrt -lpthread -Wl,-rpath -Wl,/nix/store/483y4l7853x9zaybicjqwnwinlbkw3c1-cxxtools-unstable-2021-12-23/lib -Wl,-rpath -Wl,/nix/store/w8igxmgl8snapf6kraxvc666r6c30j8x-gcc-10.3.0-lib/lib/../lib64
  /nix/store/kgjkrgjh4xclqlilirknklkvqmp9yx7c-binutils-2.38/bin/ld: .libs/cxxtz: hidden symbol `__aarch64_ldadd4_acq_rel' in /nix/store/5hp6scld4p1zx1kism1vssvyrbm9cyvm-gcc-10.3.0/lib/gcc/aarch64-unknown-linux-gnu/10.3.0/libgcc.a(ldadd_4_4.o) is referenced by DSO
  /nix/store/kgjkrgjh4xclqlilirknklkvqmp9yx7c-binutils-2.38/bin/ld: final link failed: bad value
  collect2: error: ld returned 1 exit status
  make[1]: *** [Makefile:420: cxxtz] Error 1
  make[1]: *** Waiting for unfinished jobs....
  make[1]: Leaving directory '/build/source/tools'
  make: *** [Makefile:542: all-recursive] Error 1
```
