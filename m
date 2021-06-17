From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/snapraid: init
Date: Thu, 17 Jun 2021 17:38:24 +0000
Message-ID: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello maintainers, you can just skip to [this comment](https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-864556034) for a more refined description and summary.

###### Motivation for this change

Adds a snapraid module to NixOS

A draft for now since there a few things I'm not happy with:
- [ ] It might be in the wrong directory
- [x] I haven't tested it
- [x] Snapraid can only perform one operation at a time but this isn't enforced by this module. This might require some clever (impossible?) systemd tricks to make e.g. sync wait for scrub to finish
- [ ] The config generation is a little arcane
- [ ] The choice of IO priority is a bit arbitrary - maybe it should be configurable?
- [ ] No drive pooling support outside of extraConfig, but most users (including myself) will use mergerfs amyway

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127245
base-commit: d75b67bfa4bb2dd7abad55a79426788ba2628f9f
