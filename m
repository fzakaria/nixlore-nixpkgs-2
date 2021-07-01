From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apksigcopier: init at 1.0.0
Date: Thu, 01 Jul 2021 21:56:16 +0000
Message-ID: <128921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128921
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* New package; related to Reproducible Builds for Android; used by e.g. F-Droid.
* I'm the upstream author; and also the Debian maintainer.
* I'd also like to maintain it for NixOS :smile_cat:
* (It's also available on PyPI and someone has packaged it for Arch in the AUR.)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### FIXME

* [ ] On Debian, this package recommends `apksigner` (from the Android SDK; needed for 1 of the 4 subcommands). I don't see a separate package for that in NixOS. It might be in included in some Android SDK package, but that seems like a rather large dependency. So maybe it's best to just leave it up to the user to install `apksigner`?

###### Other

* [x] Seems to build reproducibly w/ `nix-build --check`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128921
base-commit: 27749583d43c61474933eabf1e1e8c41a65f2245
