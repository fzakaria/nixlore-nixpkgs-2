From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ponyc no longer builds on main.
Date: Sat, 04 Feb 2023 21:08:36 +0000
Message-ID: <214604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214604
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build ponyc (or, actually - don't)

### Build log

Can be seen here: https://hydra.nixos.org/build/208066391/nixlog/1 - but in summary:
```
/build/source/src/libponyrt/lang/socket.c:51:10: fatal error: 'linux/dn.h' file not found
#include <linux/dn.h>
         ^~~~~~~~~~~~
1 error generated.
make[3]: *** [src/libponyrt/CMakeFiles/libponyrt.dir/build.make:430: src/libponyrt/CMakeFiles/libponyrt.dir/lang/socket.c.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:393: src/libponyrt/CMakeFiles/libponyrt.dir/all] Error 2
```
### Additional context

The new kernel headers removed DECNet and libponyrt had a dependency on it.  The excellent @stefantalpalaru opened a PR against ponyc to remove that dependency https://github.com/ponylang/ponyc/pull/4286 which was merged an in the current release.

### Notify maintainers

OHHAI @redvers

(Note: I will be raising a PR to fix this in the next few hours)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214604
