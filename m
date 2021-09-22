From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_hardened: make hardened patchset less picky
Date: Wed, 22 Sep 2021 23:57:33 +0000
Message-ID: <139038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139038
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The hardened patches include the root Makefile, so they can add the
-hardened1 string to the end of the version. Unfortunately, they include
a context string which causes them to always fail to match if the minor
version is bumped.

In some cases, it's possible to fuzzy-apply the old patchset against a
newer minor version of the kernel. To accommodate this, we use
patchutils (as from e.g. fetchpatch) to strip all the context lines
from the root Makefile's patch only. This is probably a little more
aggressive than necessary: we only really want to do this for the first
few lines in the Makefile, but this is easiest and there aren't usually
any other changes to the file.

We could also just drop the patch to the Makefile, but this would remove
the -hardened string entirely from the kernel build, which probably
isn't desirable.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139038
base-commit: ed4f741c9c7ff7d2283d216debd3a721fd1b6ec2
