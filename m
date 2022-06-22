From: "auchter" <auchter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Update hare and init himitsu
Date: Wed, 22 Jun 2022 16:23:45 +0000
Message-ID: <178594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178594
X-GitHub-Login: auchter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds two new packages, himitsu and himitsu-firefox. These packages are the first packages in nixpkgs that are written in hare, so this PR also updates the hare package and added a setup hook to correctly setup the environment for hare to find dependencies and the standard library.

- Update hare and harec to the latest revision.
- Disable a few failing test cases in hare (which have been failing since they were introduced). Seems like upstream is aware and there may be an eventual fix in qbe for this instead https://lists.sr.ht/~sircmpwn/hare-dev/patches/32575#%3CCKD36JRW1DE9.2QC7TC7GF2WPY@taiga%3E
- Add setupHook to hare to set HAREPATH to include the hare stdlib, as well as any hare libraries that are dependencies.
- Add setupHook to hare to setup HARECACHE, since if this is unset hare will default to storing it relative to $HOME, which isn't writable during a Nix build.
- Add himitsu, which is built using hare
- Add himitsu-firefox, which is built using hare an depends on himitsu (which motivated the HAREPATH setupHook)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/178594
base-commit: af2cdca23b15199ce70c7cc285226eb87b337278
