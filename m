From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-boot: add 'graceful' configuration option
Date: Sat, 02 Oct 2021 13:48:33 +0000
Message-ID: <140278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140278
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

*systemd-boot* fails to install on some machines (e.g. a HP t620 thin client) due to being unable to write the `LoaderSystemToken` EFI variable. While one could set `boot.loader.efi.canTouchEfiVariables` to `false`, this also prevents bootctl from creating a boot loader entry.

As of https://github.com/systemd/systemd/commit/351de38e4b4e6ca324346e6dbcefd224bbb3b190 systemd has added a `--graceful` flag to bootctl which provides more granular control. This commit exposes it as a module configuration option (`boot.loader.systemd-boot.graceful`).

Related NixOS issue: https://github.com/NixOS/nixpkgs/issues/75457
Related upstream issue: https://github.com/systemd/systemd/issues/13603

###### Notes

Although I had to touch `systemd-boot-builder.py`, this PR should be a no-op without a configuration entry.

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

##### Maintainers

@andir @edolstra @flokli @Kloenk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140278
base-commit: 63cdb3f7a2252f8361ff16ae75c24179188a5499
