From: "citriqa" <citriqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] makeModuleClosure: include firmware for builtin modules; various improvements
Date: Thu, 01 Jun 2023 18:25:01 +0000
Message-ID: <235431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235431
X-GitHub-Login: citriqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
the NixOS initrd only contained firmware for loadable modules, which with the default kernel config is ~all of them.
a custom kernel, however, could find itself lacking required firmware on bootup.
this uses sed to parse the `modules.builtin.modinfo` file in order to add firmware for builtin modules.

additionally, some smaller related changes were made to the script:
- in the context of copying firmware to the initrd:
  - removed workaround for upstream bug introduced in ee8572d6b31b8188f9d500a1a3036316f2aa21c0
  - added ability to copy zstd-compressed firmware to the initrd
- otherwise:
  - fixed warning from depmod

test has not been added as that seems like it would require building a whole new kernel.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235431
base-commit: a64e4f9b68b48b530e1ba0939542b3b412b4101c
