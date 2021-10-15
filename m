From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-branchless: 0.3.2 -> 0.3.6
Date: Fri, 15 Oct 2021 18:10:43 +0000
Message-ID: <141787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141787
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There were a couple of new upstream releases:
https://github.com/arxanas/git-branchless/releases/tag/v0.3.3
https://github.com/arxanas/git-branchless/releases/tag/v0.3.4
https://github.com/arxanas/git-branchless/releases/tag/v0.3.5
https://github.com/arxanas/git-branchless/releases/tag/v0.3.6

In the meantime the license has changed from Apache to GPL.

~~To successfully run the tests in the Nix sandbox this pending patch is needed:
https://github.com/arxanas/git-branchless/pull/121~~

~~Currently the implementation of `git move` has a bug where the on-disk move fails when the temporary files are stored on a separate filesystem. This can happen when the user has `/tmp` on `tmpfs`. Within the Nix sandbox all filesystems are tmpfs or overlayfs, so the corresponding tests have to be disabled. They can be reenabled when this ticket is closed:
https://github.com/arxanas/git-branchless/issues/122~~

The upstream maintainer was very responsive and helpful and has fixed all these problems and even created a new tag just for us! :+1:

Also adding myself as maintainer.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141787
base-commit: b11e0a853a16dff2844643ccffa3522d9c211366
