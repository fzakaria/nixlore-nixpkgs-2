From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Sun, 23 Jul 2023 00:49:06 +0000
Message-ID: <244941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Hello!

I've deleted most of the option declarations in `settings`, reducing the line count from ~1000 to <del>~350</del> ~300 (thanks Sandro!). Some of them were old and didn't have any effect anymore, and there are also some new undeclared ones.

I'm a little bit unsure about setting the database to sqlite as default, but it has the benefit that you can now only write `services.hedgedoc.enable = true`, and be up and running in no time.

The systemd unit has also been hardened.

To address some backwards compatability concerns:
- A lot of the `*Path` options where we had overridden the default to point at `${cfg.package}/public/*` have been removed, and they have not had any effect since March 2019 in CodiMD 1.3.0. In order for this to affect you, you would have to use an older version of hedgedoc, and not have set the options. If you have a reason to use such an old version while still using the new module, I'd assume you probably know what you're doing (maybe).
- I believe there's technically an undisclosed breaking change, where `services.hedgedoc.settings.ldap.tlsca` has been overriden to default to `/etc/ssl/certs/ca-certificates.crt`. I do not think this warrants messing around with `mkRemovedOptionModule` workarounds for submodules.
- Deprecating `workDir` should have limited effect. `uploadsPath`' default was defined in terms of `workDir`, but it should still point to the same location. I've added a warning about the case where someone were to override `workDir` without touching `uploadsPath`. The other directories which would normally exist here (hedgedoc seems to assume its workdir to be its package), have been overriden to point directly into the package, so there should be no worries about these. HedgeDoc doesn't seem to store anything else here, as the rest is stored inside its database.

I also want to raise the question about when, if ever, we could start removing the name duality in the module, but I think I will leave it as it is for this PR.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I've tested the module using `nix-build -A nixosTests.hedgedoc` and I've also been using the systemd hardening for about a week now. It has been working fine so far.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244941
base-commit: 1bf9fd0e070b0314080e0f04cb32202acd167fa6
