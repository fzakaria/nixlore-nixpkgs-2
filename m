From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scanbd fails to cross compile
Date: Mon, 05 Sep 2022 20:27:41 +0000
Message-ID: <189904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189904
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#pkgsCross.aarch64-multiplatform.scanbd`

### Build log
```
       > /nix/store/5yrngpzwj81l75rwb2abl082jn8awj7v-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ld: config.o: in function `make_script_path_abs':
       > /build/1.5.1/src/scanbd/config.c:151: undefined reference to `rpl_malloc'
       > /nix/store/5yrngpzwj81l75rwb2abl082jn8awj7v-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ld: sane.o: in function `sane_find_matching_options':
       > /build/1.5.1/src/scanbd/sane.c:553: undefined reference to `rpl_malloc'
       > /nix/store/5yrngpzwj81l75rwb2abl082jn8awj7v-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ld: /build/1.5.1/src/scanbd/sane.c:568: undefined reference to `rpl_malloc'
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:479: scanbd] Error 1
       > make[1]: Leaving directory '/build/1.5.1/src/scanbd'
       > make: *** [Makefile:425: all-recursive] Error 1
```

### Additional context
This is the same problem as addressed here for cifs-utils: https://github.com/NixOS/nixpkgs/pull/106761

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189904
