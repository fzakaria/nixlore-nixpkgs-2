From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iOS cross compilation broken
Date: Wed, 04 May 2022 14:25:33 +0000
Message-ID: <171537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171537
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Attempting to install any package from `pkgsCross.iphone64...` seems to fail building. I have already added XCode to the system and I am past #13624. All packages seem to fail to build because they can not find C / Unix standard headers. For example, when trying to install `pkgsCross.iphone64.zlib` I get:
```
...

Checking for return value of snprintf()... Yes.
Checking for attribute(visibility) support... Yes.
building
build flags: -j1 -l1 SHELL=/nix/store/5yyrxlapjd87sr01i0majvy67d69skcv-bash-5.1-p8/bin/bash PREFIX=aarch64-apple-ios- SHARED_MODE=1
aarch64-apple-ios-clang -O3 -DHAVE_HIDDEN -I. -c -o example.o test/example.c
In file included from test/example.c:8:
In file included from ./zlib.h:34:
./zconf.h:450:14: fatal error: 'stdarg.h' file not found
#    include <stdarg.h>         /* for va_list */
             ^~~~~~~~~~
1 error generated.
make: *** [Makefile:147: example.o] Error 1
builder for '/nix/store/2hwb71rx9jahiy7jf2a0161advyf7qsr-zlib-1.2.12-aarch64-apple-ios.drv' failed with exit code 2
error: build of '/nix/store/2hwb71rx9jahiy7jf2a0161advyf7qsr-zlib-1.2.12-aarch64-apple-ios.drv' failed
```
### Steps To Reproduce
Install any package from `pkgsCross.iphone64`

### Expected behavior
Some packages build and install properly.

### Additional context

As a **workaround**, if some of you are using iOS cross-compilation, can someone point me to an old commit from `nixpkgs` where things do work?

I am trying to find one but it is difficult, particularly considering that settings things up (specially adding XCode to the store) is not trivial.

I am on MacOS Monterrey 12.3.1.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171537
