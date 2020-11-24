From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rpy2: 3.2.6 -> 3.3.6, fix test etc.
Date: Tue, 24 Nov 2020 00:36:59 +0000
Message-ID: <101327.c732507602@nixpkgs.nixlore.dev>
In-Reply-To: <101327@nixpkgs.nixlore.dev>
References: <101327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101327#issuecomment-732507602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on linux-x86_64:

```
unpacking sources
unpacking source archive /nix/store/kckxwy4ngbarm8dnls31h6khbhyj1yc0-lazyeval_0.2.2.tar.gz
source root is lazyeval
setting SOURCE_DATE_EPOCH to timestamp 1552672207 of file lazyeval/MD5
patching sources
configuring
building
running tests
installing
Error: package or namespace load failed for 'utils':
 .onLoad failed in loadNamespace() for 'utils', details:
  call: system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE)
  error: cannot popen '/nix/store/nsqal2vl76faah1hs5i8h8glzhlidbp7-which-2.21/bin/which 'uname' 2>/dev/null', probable reason 'Cannot allocate memory'
Error: package or namespace load failed for 'stats':
 .onLoad failed in loadNamespace() for 'utils', details:
  call: system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE)
  error: cannot popen '/nix/store/nsqal2vl76faah1hs5i8h8glzhlidbp7-which-2.21/bin/which 'uname' 2>/dev/null', probable reason 'Cannot allocate memory'
During startup - Warning messages:
1: package 'utils' in options("defaultPackages") was not found
2: package 'stats' in options("defaultPackages") was not found
* installing *source* package 'lazyeval' ...
** package 'lazyeval' successfully unpacked and MD5 sums checked
** using staged installation
Error : .onLoad failed in loadNamespace() for 'utils', details:
  call: system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE)
  error: cannot popen '/nix/store/nsqal2vl76faah1hs5i8h8glzhlidbp7-which-2.21/bin/which 'uname' 2>/dev/null', probable reason 'Cannot allocate memory'
ERROR: installing package DESCRIPTION failed for package 'lazyeval'
* removing '/nix/store/d18q27vnxzxjki13wynzpf9a249ccpyb-r-lazyeval-0.2.2/library/lazyeval'
Warning in q("no", status = status, runLast = FALSE) :
  system call failed: No such file or directory
builder for '/nix/store/p5r2j6hngwj3bpkjc91x5dsn0cxd7vgc-r-lazyeval-0.2.2.drv' failed with exit code 1
cannot build derivation '/nix/store/lf1q5mhi298g0c9khi72fkfsalm7vmrw-python3.7-rpy2-3.3.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lf1q5mhi298g0c9khi72fkfsalm7vmrw-python3.7-rpy2-3.3.6.drv' failed
```

I am working on darwin support which fails due to missing dependencies in R.

Does not build on darwin because of https://github.com/NixOS/nixpkgs/issues/103624
