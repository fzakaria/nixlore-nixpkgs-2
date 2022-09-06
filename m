From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mupdf fails to cross-compile
Date: Tue, 06 Sep 2022 19:36:48 +0000
Message-ID: <190043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190043
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#pkgsCross.aarch64-multiplatform.mupdf`

### Build log
```
       > source/fitz/draw-path.c:1051:8: note: 'old_bx' was declared here
       >  1051 |  float old_bx, old_by;
       >       |        ^~~~~~
       > source/fitz/harfbuzz.c:30:10: fatal error: hb.h: No such file or directory
       >    30 | #include "hb.h"
       >       |          ^~~~~~
       > compilation terminated.
       > make[1]: *** [Makefile:126: build/shared-release/source/fitz/harfbuzz.o] Error 1
       > make[1]: Leaving directory '/build/mupdf-1.20.3-source'
       > make: *** [Makefile:487: shared-release] Error 2
```

### Additional context
Mupdf executes `$(shell pkg-config ...`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190043
