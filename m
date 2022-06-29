From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Wed, 29 Jun 2022 15:18:04 +0000
Message-ID: <179582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Update prl-tools to the last version, tested that it works fine under Parallels 17.

It also:
 - fixes https://github.com/NixOS/nixpkgs/issues/179117,
 - fixes https://github.com/NixOS/nixpkgs/issues/31882,
 - and fixes https://github.com/NixOS/nixpkgs/issues/79280

This PR + https://github.com/NixOS/nixpkgs/pull/179487 and simple overlays:
```nix
    self: super: {
      systemd = super.systemd.overrideAttrs (old: {
        patches = old.patches ++ [
          (super.fetchpatch {
            url = "https://gist.githubusercontent.com/catap/be19980b57e01015ada609e448ca41b8/raw/ba7e61a07bddd59336a0519dfabed2551b5a0cbc/virt-fix-detection-of-Parallels-virtualization.patch";
            sha256 = "sha256-PyCUgioN3P/C+SzwYXLaIdsWuWyT1jJvYsTPFypASyw=";
          })
        ];
      });
    }
```
allows to install parallels tools on VM fully automatically :)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179582
base-commit: d4cb9de838b79c6022ae24ba9473fda9b2ce5f7c
