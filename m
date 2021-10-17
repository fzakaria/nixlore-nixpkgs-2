From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vapoursynth: add fixes for API v4/R55+
Date: Sun, 17 Oct 2021 09:30:05 +0000
Message-ID: <141961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141961
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things changed with VapourSynth R55/the v4 API introduced in that release. This PR adds fixes for things that did not work correctly:

 * Since VapourSynth no longer bundles plugins, the flags to enable optional plugins are no longer needed. It also complains about an empty system plugin directory, which is fixed by creating an empty one.
 * VapourSynth is updated to R57 for fixes implemented upstream.
 * vsedit does not support the v4 API and therefore does not work with VapourSynth R55+. This is fixed by switching to [a fork](https://github.com/YomikoR/VapourSynth-Editor), which adds API v4 compatibility.

###### Motivation for this change

Having working packages in nixpkgs.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141961
base-commit: 3d8ffb1fa4edd41693bf0f64f81c2e2e0c4231df
