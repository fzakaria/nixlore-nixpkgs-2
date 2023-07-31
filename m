From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] netbox: 3.5.6 -> 3.5.7 + migration fixes + upgrade NixOS test
Date: Mon, 31 Jul 2023 13:38:39 +0000
Message-ID: <246354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246354
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Changelog: https://github.com/netbox-community/netbox/releases/tag/v3.5.7

Some other fixes:

Move migrations into the `preStart` of `netbox.service`, and run the `reindex` command, to allow searches. These migrations are now only run on upgrade/downgrade, or on first run since application of this PR.

Add a `netbox-upgrade` test to test that the upgrade from NetBox 3.3 -> netbox 3.5 works fine. This test can be reused later for other major upgrades.

## Things done

All NetBox-related tests pass (`netbox`, `netbox_3_3`, `netbox-upgrade`)

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- netbox

---

cc @RaitoBezarius & @n0emis

Let me know if either of you want to be added as maintainer of the `netbox-upgrade` test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246354
base-commit: e0e6b6909977de63dab514efbf5470bc31e7055e
