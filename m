From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/udev: silence harmless warnings
Date: Tue, 06 Jun 2023 18:20:01 +0000
Message-ID: <236322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236322
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is something I had on my list for a while.

`udevRulesFor` generates a lot of warnings like:

    substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything
    in file '/nix/store/.../95-dm-notify.rules'

due to the (preemptive) substitution of common paths in the default udev rules.
In this case a file having no matches is not unepected and poses no issue at
all.

###### Things done

- [x] Tested with `nixosTests.simple`, not sure what else to do
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236322
base-commit: 9328447b76c8499916a2c24f036683d6327b9693
