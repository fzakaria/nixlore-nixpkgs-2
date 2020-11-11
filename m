From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc fails to build on macOS
Date: Wed, 11 Nov 2020 10:15:19 +0000
Message-ID: <103356.c725334753@nixpkgs.nixlore.dev>
In-Reply-To: <103356@nixpkgs.nixlore.dev>
References: <103356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103356#issuecomment-725334753
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I think that you meant @edolstra and not `@eelco`, please check in `maintainers/maintainer-list.nix` first which GitHub handle is *actually* associated with a maintainer.

Also, do you have something like `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` set in your environment? Because `glibc` is actually supported for Linux platforms *only* and shouldn't even evaluate on darwin.

FWIW I updated the patches (basically, all references to the `sunrpc/`-subtree had to be removed as this deprecated feature was dropped entirely in 2.32), so my local diff currently looks like this: https://gist.github.com/Ma27/2e2fc652d027d6aebe2cb200eb6bf7da

However, when trying to build `glibc` on a macOS machine, you'll get the following errors while running `./configure`:

```
sparc x86_64 checking whether clang compiles in -mx32 mode by default... no

configure: error:
*** The GNU C library is currently unavailable for this platform.
*** If you are interested in seeing glibc on this platform visit
*** the "How to submit a new port" in the wiki:
***   https://sourceware.org/glibc/wiki/#Development
*** and join the community!
builder for '/nix/store/mqvnddf484qxlf3q8d1d73pqjm0c8abh-glibc-2.32.drv' failed with exit code 1
error: build of '/nix/store/mqvnddf484qxlf3q8d1d73pqjm0c8abh-glibc-2.32.drv' failed
```

cc @vcunat @SuperSandro2000
