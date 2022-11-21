From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Mon, 21 Nov 2022 23:06:54 +0000
Message-ID: <202265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
https://github.com/bottlesdevs/Bottles/releases/tag/2022.11.14

The performance problems are no more! Also, `steam-run` has been replaced with a proper FHS sandbox.

Problems to solve (the ones solved have been edited out):
- vkBasalt works, but because it's a Vulkan layer it **must** be installed with `environment.systemPackages` or `nix-env -i`, just having a path that links to it isn't enough. Unfortunately, without turning Bottles into a module, there is no way to make sure that vkBasalt is actually installed the proper way. This leaves a choice:
  - vkBasalt is supported (by putting it in `targetPkgs`), and in Bottles the checkbox to enable it will always be toggleable. However, if vkBasalt isn't installed the proper way, the checkbox won't do anything. (Partial solution: patch the text describing the option to inform that vkBasalt needs to be installed)
  - Don't support vkBasalt at all, in Bottles the checkbox will be forced off.
  - Create a Bottles module just for that.
- The new FHS sandbox needs more testing.
  - Also, should Bottles' option to use the Steam runtime be enableable (since it's not using `steam-run`)?

Fixes #203051.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202265
base-commit: 5693d05876439da3fe70ea42a2c65d3a25a62871
