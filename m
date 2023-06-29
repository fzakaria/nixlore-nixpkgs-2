From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross compiled binaries segfault on pthread_cancel(3) due to missing libgcc_s.so
Date: Thu, 29 Jun 2023 07:22:34 +0000
Message-ID: <240484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240484
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is entirely my fault. :cry: 

##### The problem

Any binary using our `pkgsCross.*.glibc` built after #209870 but before #238154 which attempts to use `pthread_cancel(3)` will (deliberately) segfault.

Since there is no error message and because `pthread_cancel(3)` is a somewhat-obscure API this is extremely frustrating to troubleshoot.

##### The reason for the problem

The cross compiler we were using to build `glibc` between those two commits didn't have a `libgcc_s.so`.  So when `glibc` attempts to `dlopen()` `libgcc_s.so`, it can't find it.  The `glibc` developers believe that segfaulting without an error message is the right thing to do in this situation.

##### Additional details

Our cross compilers don't (currently) bootstrap using the normal stdenv stages.

The "first stage" gcc (`crossStageStatic` for cross), doesn't produce a `libgcc_s.so` since it is a "static only" compiler.  This compiler is used to compile `glibc`.  Because `libgcc_s.so` doesn't exist when `glibc` is built, `pkgsCross.*.glibc.stdenv.cc.cc.libgcc` doesn't exist.  So `user-defined-trusted-dirs` isn't added to `Makeflags` and `glibc` doesn't know where to look for `libgcc_s.so`.  Also, cross-compiled `glibc`s won't pull `libgcc` into their closure like they should.

This is fixed by:

https://github.com/NixOS/nixpkgs/pull/238154

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240484
