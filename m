From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: refactor
Date: Sun, 10 Jul 2022 03:46:30 +0000
Message-ID: <180889.r1033587096@nixpkgs.nixlore.dev>
In-Reply-To: <180889@nixpkgs.nixlore.dev>
References: <180889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180889#pullrequestreview-1033587096
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guile still fails (cherry-picked to master and tested native build, x86_64-linux), note that this is [experimental release](https://github.com/ivmai/bdwgc/commit/47e9106c17b72e9ee5501308f69ea94531e798b3) and previously reverted in https://github.com/NixOS/nixpkgs/pull/152145#issuecomment-1001133645
```
Making all in libguile
make[2]: Entering directory '/build/guile-2.2.7/libguile'
  GEN      libpath.h
  SNARF  alist.x
In file included from ../libguile/bdw-gc.h:47,
                 from ../libguile/gc.h:156,
                 from ../libguile/pairs.h:28,
                 from ../libguile/_scm.h:74,
                 from alist.c:25:
/nix/store/iw749gq7s1szysr688llqc65d2k2r8a5-boehm-gc-8.2.0-dev/include/gc/gc.h:1784:11: fatal error: gc_pthread_redirects.h: No such file or directory
 1784 | # include "gc_pthread_redirects.h"
      |           ^~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [Makefile:4264: alist.x] Error 1
make[2]: Leaving directory '/build/guile-2.2.7/libguile'
make[1]: *** [Makefile:1857: all-recursive] Error 1
make[1]: Leaving directory '/build/guile-2.2.7'
make: *** [Makefile:1743: all] Error 2
```
