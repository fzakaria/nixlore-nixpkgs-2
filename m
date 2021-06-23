From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Qemu restoration
Date: Wed, 23 Jun 2021 16:37:30 +0000
Message-ID: <127933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The NixOS QEMU module has always been in pretty degraded
state: most of the options are not type-checked or
documented (I think the reason is that the module is not
in the manual, can we fix this too?). Manipulating the
`qemu.options` is painful and `qemu.networkingOptions`
makes a very good footgun. Lots of options are hard-coded
and it's not clear how to override them[1][2].

So, here I try to clean up things a bit and adding some
higher-level options for
- Forwarding ports
- Sharing directories via 9pfs
- Changing screen resolution

The change is quite big but I tried to break into smaller commits.

[1]: https://github.com/NixOS/nixpkgs/issues/18523
[2]: https://github.com/NixOS/nixpkgs/issues/112742

###### Things done

- [x] Tested `virtualisation.resolution`
- [x] Tested host port forwarding
- [x] Tested guest port forwarding
- [x] Tested directory sharing (/nix/store itself is done using the new option)
- [x] Tested `nixos-rebuild build-vm`
- [x] Tested `nixos-build-vms`
- [x] Tested several `nixosTests`
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127933
base-commit: bdc01cb993202faee85c8beae7c304a2a1115c8e
