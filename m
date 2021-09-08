From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 08 Sep 2021 05:35:08 +0000
Message-ID: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upgrade tensorflow to the latest version.

Upgrading tensorflow required a number of changes to related libraries and dependencies. For some reason tensorflow 2.6.0 introduces a dependency on `clang`, the Python package, so we must package that as well. In addition, keras and tensorflow-estimator must be kept up to date with the same version as tensorflow, hence those commits as well.

~The main blocker right now is that `tensorflowWithCuda` is broken. It fails with the message `patchelf: maximum file size exceeded` in the final install phase.~ This has been fixed. This appears to be related to
* https://github.com/NixOS/patchelf/pull/256
* https://github.com/NixOS/patchelf/issues/62#issuecomment-711986300
* https://github.com/NixOS/nixpkgs/issues/94032
* https://github.com/NixOS/patchelf/issues/222

TODO:
- [x] The default `tensorflow` builds and passes tests (though it takes 24 CPU hours)
- [x] Fix `tensorflowWithCuda`

Optionally,
- [ ] Should we also upgrade the `-bin` derivation?

###### Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137069
base-commit: 75ba363f872c39cca5d522538d6a29ba3087e225
