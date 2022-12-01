From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] open-watcom-v2-unwrapped: unstable-2022-10-03 -> unstable-2023-01-30, more platforms
Date: Thu, 01 Dec 2022 15:43:58 +0000
Message-ID: <203943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203943
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- bump
- adjust patching to some changes to the date embedding
- enable on more platforms
  - [Aarch64](https://github.com/open-watcom/open-watcom-v2/blob/6609ddae017214cf702b8ed541a0d378abcb16ca/build/makeinit#L111) (new, tested on aarch64-linux, aarch64-darwin untested)
  - [32-bit ARM](https://github.com/open-watcom/open-watcom-v2/blob/6609ddae017214cf702b8ed541a0d378abcb16ca/build/makeinit#L107) (already existed but I can't test it)
  - [MIPS](https://github.com/open-watcom/open-watcom-v2/blob/6609ddae017214cf702b8ed541a0d378abcb16ca/build/makeinit#L101) (32-bit support should be there but the wrapper won't know where the binaries are placed, feedback from anyone on this would be appreciated!)

(PPC should be supported too but there's no convenient entry for that in doubles.nix, wrapper also won't know where the binaries are)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203943
base-commit: 0ee931c4a91dce8fa6077b904aeed2501573f95b
