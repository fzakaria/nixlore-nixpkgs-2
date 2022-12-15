From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 15 Dec 2022 03:14:36 +0000
Message-ID: <206179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A bunch of small improvements to the Gitea module.
Highlights:
- make service group configurable
- add `customDir` option
  I use this to prevent the config which contains secrets (and the other secret files) from being stored in a persistent folder by using `customDir=/run/gitea/custom`.
- convert more simple settings to freeform
  Two commits have this goal. I split the second one since it requires changes to `pkgs.formats.ini` so I can easily revert it if needed.
  The main `formats` change is to support an optional global section. I added a test.
  I also needed to add support for append text to the result to support `extraConfig`. I don't think this is the best approach, and will add a review comment about this.

All changes are backwards compatible. `enableUnixSocket` could be removed instead of deprecated if back-compat is not worth the (minimal) extra complexity.
Also I think we should drop the `extraConfig` as it adds complexity to the `formats` that we don't need here.

The `lfs` options could also be replaced by options under `settings`. I didn't do that since I think those Gitea settings aren't really clear. So, IMO, the NixOS option adds value. Let me know if you'd like me to also rename them.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206179
base-commit: a01cd788140d38ed2279d5bf35f05a0461aafcbb
