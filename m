From: "kocielnik" <kocielnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.Monadoro: remove from broken pkgs
Date: Sat, 11 Dec 2021 13:15:33 +0000
Message-ID: <150245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150245
X-GitHub-Login: kocielnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package tests are fixed in the recent version (0.2.6.0).

###### Motivation for this change

Monadoro tests that used to fail are fixed in the new version (0.2.6.0).

###### Things done

- [x] Built and ran tests
  - `nix-build --no-out-link -A haskellPackages.Monadoro --arg config '{ allowBroken = true; }'`
- [x] Built on platform x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
  - No dependencies needed recompiling in regard to this change.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
  - Result: nothing to be changed
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150245
base-commit: 5708a5324926da3034bebdababdebc30ce69b231
