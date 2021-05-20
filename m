From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gambit: Fails to build since deterministically built gcc PR merge
Date: Thu, 20 May 2021 09:15:59 +0000
Message-ID: <123685.c844898683@nixpkgs.nixlore.dev>
In-Reply-To: <123685@nixpkgs.nixlore.dev>
References: <123685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123685#issuecomment-844898683
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with "Illegal instruction: 4" with `cc = gcc;` restored.

Will investigate more later, but possibilities:

* The deterministic wrapper is not compatible with Mac ABI somehow?
* The deterministic wrapper is not applied (or not applied correctly) here?

Doesn't this mean that plain old gcc won't work on Darwin now?  A simple Hello, world does work.

```
DYLD_LIBRARY_PATH=..: ../gsc-boot -:~~bin=../bin,~~lib=../lib,~~include=../include -f -c  -prelude "(define-cond-expand-feature|enable-type-checking|)(define-cond-expand-feature|disable-auto-forcing|)(define-cond-expand-feature|enable-sharp-dot|)(define-cond-expand-feature|enable-bignum|)(define-cond-expand-feature|enable-ratnum|)(define-cond-expand-feature|enable-cpxnum|)(define-cond-expand-feature|disable-smp|)(##include\"../lib/header.scm\")" _io.scm
DYLD_LIBRARY_PATH=..: ../gsc-boot -:~~bin=../bin,~~lib=../lib,~~include=../include -f -c  -prelude "(define-cond-expand-feature|enable-type-checking|)(define-cond-expand-feature|disable-auto-forcing|)(define-cond-expand-feature|enable-sharp-dot|)(define-cond-expand-feature|enable-bignum|)(define-cond-expand-feature|enable-ratnum|)(define-cond-expand-feature|enable-cpxnum|)(define-cond-expand-feature|disable-smp|)(##include\"../lib/header.scm\")" _num.scm
DYLD_LIBRARY_PATH=..: ../gsc-boot -:~~bin=../bin,~~lib=../lib,~~include=../include -f -c  -prelude "(define-cond-expand-feature|enable-type-checking|)(define-cond-expand-feature|disable-auto-forcing|)(define-cond-expand-feature|enable-sharp-dot|)(define-cond-expand-feature|enable-bignum|)(define-cond-expand-feature|enable-ratnum|)(define-cond-expand-feature|enable-cpxnum|)(define-cond-expand-feature|disable-smp|)(##include\"../lib/header.scm\")" _std.scm
DYLD_LIBRARY_PATH=..: ../gsc-boot -:~~bin=../bin,~~lib=../lib,~~include=../include -f -c  -prelude "(define-cond-expand-feature|enable-type-checking|)(define-cond-expand-feature|disable-auto-forcing|)(define-cond-expand-feature|enable-sharp-dot|)(define-cond-expand-feature|enable-bignum|)(define-cond-expand-feature|enable-ratnum|)(define-cond-expand-feature|enable-cpxnum|)(define-cond-expand-feature|disable-smp|)(##include\"../lib/header.scm\")" _repl.scm
make[2]: *** [makefile:168: _std.c] Illegal instruction: 4
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [makefile:168: _repl.c] Illegal instruction: 4
make[2]: *** [makefile:168: _num.c] Illegal instruction: 4
make[2]: *** [makefile:168: _io.c] Illegal instruction: 4
make[2]: Leaving directory '/private/tmp/nix-build-gambit-4.9.3.drv-0/gambit-v4_9_3/lib'
make[1]: *** [makefile:466: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gambit-4.9.3.drv-0/gambit-v4_9_3'
make: *** [makefile:114: from-scratch] Error 2
error: builder for '/nix/store/38nfp84g07psjircpnwnrilmg911x2k9-gambit-4.9.3.drv' failed with exit code 2;
       last 10 log lines:
       > DYLD_LIBRARY_PATH=..: ../gsc-boot -:~~bin=../bin,~~lib=../lib,~~include=../include -f -c  -prelude "(define-cond-expand-feature|enable-type-checking|)(define-cond-expand-feature|disable-auto-forcing|)(define-cond-expand-feature|enable-sharp-dot|)(define-cond-expand-feature|enable-bignum|)(define-cond-expand-feature|enable-ratnum|)(define-cond-expand-feature|enable-cpxnum|)(define-cond-expand-feature|disable-smp|)(##include\"../lib/header.scm\")" _repl.scm
       > make[2]: *** [makefile:168: _std.c] Illegal instruction: 4
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: *** [makefile:168: _repl.c] Illegal instruction: 4
       > make[2]: *** [makefile:168: _num.c] Illegal instruction: 4
       > make[2]: *** [makefile:168: _io.c] Illegal instruction: 4
       > make[2]: Leaving directory '/private/tmp/nix-build-gambit-4.9.3.drv-0/gambit-v4_9_3/lib'
       > make[1]: *** [makefile:466: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-gambit-4.9.3.drv-0/gambit-v4_9_3'
       > make: *** [makefile:114: from-scratch] Error 2
       For full logs, run 'nix log /nix/store/38nfp84g07psjircpnwnrilmg911x2k9-gambit-4.9.3.drv'.
```
