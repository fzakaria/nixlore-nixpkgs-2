From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Hydra updates 2
Date: Mon, 09 May 2022 20:23:11 +0000
Message-ID: <172242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172242
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

First batch of hydra updates, picked and rebased from https://github.com/NixOS/nixpkgs/pull/160202.

Since tests are now enabled, this gives some confidence in that everything's working ok.

TBD are some other changes in the other PR, but let's get this in first to get started.

Note that the latest version of hydra in this patchset doesn't work with nix_2_4 or nix_2_8 (test failures), so I picked nix_2_6 (others may or may not work too). Hopefully we can update that when we update hydra again.

cc @lheckemann @dasJ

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

<s>Running the nixos test for hydra now...</s> ofborg did that for me, success on x86_64-linux

ZHF: https://github.com/NixOS/nixpkgs/issues/172160 (fixes the hydra build: https://hydra.nixos.org/build/176040460/nixlog/2)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172242
base-commit: b2c14fec914854e44d47edcf7122ffbb9edb2add
