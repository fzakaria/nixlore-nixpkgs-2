From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.python-mapnik: fix build on x86_64
Date: Sat, 13 May 2023 20:33:59 +0000
Message-ID: <231735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231735
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

For Python3.10: disable the OGR test, which fails since a gdal update at af10ec1c5b7af7106a5b5ea2b633275d549d7e8c (Upstream tests are still considered unreliable according to https://github.com/mapnik/python-mapnik/issues/255).

For Python3.11: use the 1.82 version of boost instead of the default 1.79. The import checks didn't pass because of a boost binding problem solved by https://github.com/boostorg/python/pull/385.

ZHF: #230712

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - the few non-disabled tests of the upstream testsuite.
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### nixpkgs-review output

Ran `nix run '.#nixpkgs-review' -- rev HEAD --print-result`

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231735
base-commit: 0b530a72bd17b3cb83923f3d3e1165726902a78b
