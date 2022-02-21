From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] mips64el support
Date: Mon, 21 Feb 2022 04:44:23 +0000
Message-ID: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the hopefully-uncontroversial parts of my mips64el nixpkgs support patches.

The commits in this PR are also the only ones needed in order for Hydra to produce a usable bootstrap-files.tar.xz (#161162, #161159, #161163, #161925, #161925, and #162070 are needed to *use* the tarball, but not to generate it).

Mostly this just adds definitions.  MIPS has an uncharacteristically-large space of (architecture,abi,endianness) permutations; I added all of them to `lib/systems/platforms.nix` but elsewhere (in the next PR) reference only the ones used.

Currently `lib/systems/inspect.nix` has a single `isMips` predicate, which is a bit ambiguous now that we will have both mips64 and mips32 support (and, for mips64, two different ABIs neither of which is better than the other in all cases).  I have therefore added four new predicates (`isMips32`, `isMips64`, `isMips64n32`, and `isMips64n64`).  I suggest that we treat the ambiguous `isMips` as deprecated moving forward, and encourage people to use the more-specific predicates.  These predicates are used mainly for enabling/disabling target-specific workarounds, and in practice it is extremely rare that both mips32 and mips64 need a workaround and also *need exactly the same workaround*.

The separate predicates for ABI are, unfortunately, useful.  Mips64n32 is great for low-RAM routers (most have much less than 4GB).  Unfortunately neither golang nor boost supports n32.  In the case of boost there is hope: the needed support is just a single assembler file that saves/restores the CPU state.  Unfortunately until that is written nix can't bootstrap on n32.

So, that's the reason for having four different predicates.  If the need for them is still unclear, take a look at the next few PRs I submit for example usage.

###### Motivation for this change

Octeons are awesome.  That is motivating for me.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161158
base-commit: b77a575dc8f825eb82d6a916fe01fe953d93033e
