From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Fri, 24 Jun 2022 23:39:23 +0000
Message-ID: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[vsketch](https://github.com/abey79/vsketch) is a generative art toolkit for pen-plotter devices.

In this PR I have packaged it along with a handful of simple python dependencies:

- init [plottertools/pnoise](https://github.com/plottertools/pnoise) at 0.2.0
- init [meerk40t/svgelements](https://github.com/meerk40t/svgelements) @ 1.6.12-ish
- init [CabbageDevelopment/qasync](https://github.com/CabbageDevelopment/qasync) at 0.23.0
- init [abey79/vpype](https://github.com/abey79/vpype) at 1.10.0

I'm not super excited to interleave all these changes in to a single PR but managing a workflow with multiple PRs that will keep my local nixpkgs running while I build this is mostly infeasible with my skills and tools :sweat_smile: ...

In this PR there are also some changes for `watchfiles` which is one of the dependencies. This is separated out in to #178900. I would solicit fab's feedback there, merge it and rebase this PR on top of that.

I don't think this needs to be backported or have changelog stuff created, but this is only my first few nixpkgs other than #176978

vpype is complicated enough on its own with [plugin ecosystem](https://github.com/abey79/vpype/#plug-ins) that should be made available in nixpkgs, but I would prefer to refactor this package when packaging the plugins in future PRs.

Sorry this is a bit messy, I just want these out of my personal nixpkgs checkout...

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178901
base-commit: 739464517b45222c136278739a949ecc8f6ed841
