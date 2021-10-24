From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] duckstation: 2021-10-01 -> 2021-10-19
Date: Sun, 24 Oct 2021 12:29:07 +0000
Message-ID: <142741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142741
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updating the package is more of an excuse for the following improvements:
- Vulkan now works;
- Games can be launched in the Qt interface on a Wayland session;

However the latter, due to a bug on Duckstation side, required me to disable DRMKMS from Cmake's flags (I didn't remove the `mesa` dependency though). Whether to accept the regression or to wait for them to fix the issue is your choice. https://github.com/stenzek/duckstation/issues/2630

###### Things done
I also found out that the cubeb audio backend, previously thought broken, actually does work... if you switch to it while a game is running. Considering that there are weird problems with cubeb on Citra too (#142700), maybe it's an issue with `libpulseaudio`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/142741
base-commit: e83a6a94fae214005e1e84551fe06e2b375ae56d
