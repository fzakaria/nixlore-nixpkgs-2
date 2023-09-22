From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] resholve: fix oildev
Date: Fri, 22 Sep 2023 03:44:30 +0000
Message-ID: <256612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256612
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke (e.g. https://hydra.nixos.org/build/235955701) after the python2 update in #256132. Also including a dep removal that I inadvertently left out the last time I updated this.

@SuperSandro2000

Result of `nixpkgs-review pr 256612` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- aaxtomp3
- arch-install-scripts
- bash-preexec
- bashup-events32
- bashup-events44
- bats
- dgoss
- git-ftp
- ix
- locate-dominating-file
- mons
- msmtp
- packcc
- pdf2odt
- pdfmm
- resholve
- resholve.dist
- s0ix-selftest-tool
- shunit2
- wgnord
- wsl-vpnkit
- yadm
- zxfer

Result of `nixpkgs-review pr 256612` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- aaxtomp3
- bash-preexec
- bashup-events32
- bashup-events44
- bats
- git-ftp
- ix
- locate-dominating-file
- mons
- msmtp
- packcc
- pdf2odt
- shunit2
- yadm

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256612
base-commit: 5e32d54dabd320b51549398d4843976224301c5b
