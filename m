From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python39Packages.clickgen: 1.1.9 -> 1.2.0, mark as broken on darwin
Date: Wed, 11 May 2022 02:22:00 +0000
Message-ID: <172436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172436
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

ZHF: #172160

The failing builds are related to Darwin. ~~I will set this PR as a draft and see the ofborg results first before merging~~ As I don't know how to fix this on Darwin, I will mark it as broken (it cannot build `xcursorgen.so`, which is needed for the tests and its functionality):
```
       > Processing ./clickgen-1.2.0-py3-none-any.whl
       > Requirement already satisfied: Pillow>=8.1.1 in /nix/store/7xkw1qqviqkjlx2s77dribzm10bj4aj2-python3.9-pillow-9.1.0/lib/python3.9/site-packages (from clickgen==1.2.0) (9.1.0)
       > Installing collected packages: clickgen
       > Successfully installed clickgen-1.2.0
       > /private/tmp/nix-build-python3.9-clickgen-1.2.0.drv-0/source
       > clang -Wextra -Wall   -Wl,-zdefs -shared -o xcursorgen.so -fPIC  xcursorgen.c -lX11 -lXcursor -lpng -lz
       > ld: unknown option: -zdefs
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [Makefile:9: xcursorgen.so] Error 1
       For full logs, run 'nix log /nix/store/1w5j8xvwknp388ymlhhp9pgv5hika2zh-python3.9-clickgen-1.2.0.drv'.
```
If someone with a darwin machine wants to figure out how to build `xcursorgen.so`, feel free to do so.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172436
base-commit: 2fbc5d508577f3cd3b9dbd87d12e60c79df4386e
