From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunderbird: improve integration by depending on xdg-utils
Date: Sat, 10 Jul 2021 14:08:22 +0000
Message-ID: <129850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129850
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In the absence of xdg-utils (on linux, when firefox defaults to that) thunderbird incorrectly reports that it is not the default mail reader. It could be wiser to skip that "integration" when the command is not found, but it is not how thunderbird proceeds. See https://searchfox.org/comm-central/rev/c530d3a7895a1b0b4034946d6e27f275637bf379/mail/components/shell/nsGNOMEShellService.cpp#225-247

Furthermore, the use of SNAP_NAME introduced in https://github.com/NixOS/nixpkgs/pull/61980 force thunderbird to run in snap mode, making xdg-utils a hard requirement, because in that mode it does not use the gnome service for that (see searchfox link above).

This commit (re?)introduces xdg-utils as a dependency for thunderbird and thunderbird-bin.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129850
base-commit: 8d8d78f1f684b6f7176073c23d34b4fc472d5d54
