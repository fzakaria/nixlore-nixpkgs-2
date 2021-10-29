From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plasma5: set default session to plasma X11 and fix sddm
Date: Fri, 29 Oct 2021 14:47:53 +0000
Message-ID: <143673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143673
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As suggested by @ttuegel in https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-951393788 and many others in #143272, set the default session to plasma X11 instead of wayland for now.

`sddm` upstream currently doesn't support system-wide default session (https://github.com/sddm/sddm/issues/326), I implemented it in a patch in this PR. I'll maybe upstream it later if time permits.
Note that if you logined non-default session once, it will be selected in the next time. That is, the last logined session still takes precedence over system-wide default session.

Tested in nixos vm.

cc: @abbradar @tobiasBora

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143673
base-commit: f8232491252438cd70b93554e31fe8238a573636
