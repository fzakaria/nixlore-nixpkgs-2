From: "smasher164" <smasher164@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rakudo >= 2021.07 does not build successfully on Darwin
Date: Sat, 30 Oct 2021 22:04:59 +0000
Message-ID: <143908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143908
X-GitHub-Login: smasher164
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Rakudo](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/interpreters/rakudo/default.nix) >= 2021.07 does not build successfully on Darwin. A bisect over commits shows this:

- 2021.10 - 6f8af6097c1c990d8671a788b504f44f43139001 - does not work
- 2021.07 - 662dbb477f2a0169357c8a98d5b100230d6ff3f8 - does not work
- 2021.06 - c4b95abcb3664bc5378f0b9cebbc0fa0bf508881 - works
- 2020.12 - 12c818e83af7da07e523b26b0fb23c82e0552975 - works

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout this repo: https://github.com/smasher164/tapl on Darwin. (I'm on MacOS Big Sur).
2. Change line 4 `inputs.nixpkgs-raku.url` from `"github:nixos/nixpkgs/c4b95abcb3664bc5378f0b9cebbc0fa0bf508881";` to `"github:nixos/nixpkgs/6f8af6097c1c990d8671a788b504f44f43139001";`.
3. Run `nix develop`.

Observe the build failure in the output:
```
error: builder for '/nix/store/dhs8r7g56rgp7awd20wzcygsv63qmbid-rakudo-2021.10.drv' failed with exit code 4;
       last 10 log lines:
       > strip is /nix/store/5wffha93hfm4jnd1x8g1928hp97s8aw9-cctools-binutils-darwin-949.0.1/bin/strip
       > stripping (with command strip and flags -S) in /nix/store/2m3f27rh9crx2bgzsgds0bzbpxljpsw3-rakudo-2021.10/bin
       > patching script interpreter paths in /nix/store/2m3f27rh9crx2bgzsgds0bzbpxljpsw3-rakudo-2021.10
       > /nix/store/2m3f27rh9crx2bgzsgds0bzbpxljpsw3-rakudo-2021.10/bin/perl6-gdb-m: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
       > /nix/store/2m3f27rh9crx2bgzsgds0bzbpxljpsw3-rakudo-2021.10/bin/rakudo-valgrind-m: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
       > /nix/store/2m3f27rh9crx2bgzsgds0bzbpxljpsw3-rakudo-2021.10/bin/perl6-lldb-m: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
       > /nix/store/2m3f27rh9crx2bgzsgds0bzbpxljpsw3-rakudo-2021.10/bin/perl6-valgrind-m: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
       > /nix/store/2m3f27rh9crx2bgzsgds0bzbpxljpsw3-rakudo-2021.10/bin/rakudo-lldb-m: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
       > /nix/store/2m3f27rh9crx2bgzsgds0bzbpxljpsw3-rakudo-2021.10/bin/rakudo-gdb-m: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
       > sed: no input files
       For full logs, run 'nix log /nix/store/dhs8r7g56rgp7awd20wzcygsv63qmbid-rakudo-2021.10.drv'.
error: 1 dependencies of derivation '/nix/store/gwq1ka8z3fqcrqfbbxwvrman4idy0f9f-nix-shell-env.drv' failed to build
```
For the full log, see [here](https://github.com/NixOS/nixpkgs/files/7447661/nix-log.txt).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143908
