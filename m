From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: fix cross compilation to windows
Date: Sun, 01 Aug 2021 18:33:06 +0000
Message-ID: <132188.c890566691@nixpkgs.nixlore.dev>
In-Reply-To: <132188@nixpkgs.nixlore.dev>
References: <132188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132188#issuecomment-890566691
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this isn't quite right.
While it fixes the build issue, and makes `pkgsCross.mingwW64.hello` run fine (via wine) on top of `master`, that's not the case for `staging` - there it still builds but we get a runtime crash from not finding dlls.

> adding -lssp could probably go in pkgs/build-support/cc-wrapper/add-hardening.sh maybe?

This ended up breaking other things, including a dependency of `gmp`: `mcfgthreads-x86_64-w64-mingw32-git`, because it can't find `libssp`
```
configure:2726: $? = 1
configure:2746: checking whether the C compiler works
configure:2768: x86_64-w64-mingw32-gcc    conftest.c  >&5
/nix/store/d8j3pwvdgqpm06qsg37d0w8j0w8vcsza-x86_64-w64-mingw32-binutils-2.35.1/bin/x86_64-w64-mingw32-ld: cannot find -lssp
collect2: error: ld returned 1 exit status
```

It seems actually fixing this requires #38632, which in turn requires #132340, so I'm marking this as a draft for the time being.
