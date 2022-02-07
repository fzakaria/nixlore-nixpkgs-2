From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] http-parser: fix build on armv7l-linux
Date: Mon, 07 Feb 2022 00:52:49 +0000
Message-ID: <158419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158419
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Trying to build `mobile-nixos` system on an armv7l device leads to
```
...
http_parser v2.9.4 (0x020904)
sizeof(http_parser) = 32
test_g: test.c:4224: main: Assertion `sizeof(http_parser) == 4 + 4 + 8 + 2 + 2 + 4 + sizeof(void *)' failed.
qemu: uncaught target signal 6 (Aborted) - core dumped
checking for sys/types.h... yes
make: *** [Makefile:76: test] Aborted (core dumped)
error: builder for '/nix/store/d1qbck4cki8mx207360aq9i2rl1nq22y-http-parser-2.9.4.drv' failed with exit code 2;
       last 10 log lines:
       > gcc -Wall -Wextra -Werror -O0 -g   http_parser_g.o test_g.o -o test_g
       > gcc -I. -DHTTP_PARSER_STRICT=0  -Wall -Wextra -Werror -O3  -c http_parser.c
       > gcc -I. -DHTTP_PARSER_STRICT=0  -Wall -Wextra -Werror -O3  -c test.c -o test.o
       > gcc -Wall -Wextra -Werror -O3   http_parser.o test.o -o test_fast
       > ./test_g
       > http_parser v2.9.4 (0x020904)
       > sizeof(http_parser) = 32
       > test_g: test.c:4224: main: Assertion `sizeof(http_parser) == 4 + 4 + 8 + 2 + 2 + 4 + sizeof(void *)' failed.
       > qemu: uncaught target signal 6 (Aborted) - core dumped
       > make: *** [Makefile:76: test] Aborted (core dumped)
       For full logs, run 'nix log /nix/store/d1qbck4cki8mx207360aq9i2rl1nq22y-http-parser-2.9.4.drv'.
waiting for lock on '/nix/store/7hwdaw0ylqf4vx4b2fl23p3iffmqrnjv-keyutils-1.6.3-lib', '/nix/store/kbzvs1ch16a5js95pcak146mlj7d52ch-keyutils-1.6.3', '/nix/store/lad7a023ana63w5apbwmzjp64xbh5aqp-keyutils-1.6.3-dev'...
error: 1 dependencies of derivation '/nix/store/6c3qfscz5fmrhfnjvkgbsi0vsz1ifiww-nodejs-14.18.1.drv' failed to build
building '/nix/store/b8dindd1ing614yc3wb9sciy69iv0xwi-icu4c-67.1.drv'...
error: 1 dependencies of derivation '/nix/store/wjdnq0bh7h3r8pf89ar1jd1f30yyhg7y-svgo-2.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vsaqw36zyqmfq6q3p84wqlghdvjgq5ph-gui-assets.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7h06spmr7fz85z7qxrnm5y068h86w2a3-boot-recovery-menu.mrb.drv' failed to build
...
```
Fixed upstream by https://github.com/nodejs/http-parser/issues/507

@samueldr

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158419
base-commit: b497e8785af9c19cac0290215825e1916c052a34
