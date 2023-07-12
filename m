From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quark-goldleaf: init at 0.10.1
Date: Wed, 12 Jul 2023 13:59:17 +0000
Message-ID: <243076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243076
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds 1 package: `quark-goldleaf`.

---

The actual program is called Quark, however, there already exists a package named `quark` so this was called `quark-goldleaf` because the project is only together used with the program called Goldleaf, running on the Nintendo Switch.

The PR also adds a `udev` rule which allows the Nintendo Switch to be detected by Quark.
I found that if you disconnect and then reconnect the Nintendo Switch, only by using `MODE="0666"` will it work without rebooting the PC.

Link to Goldleaf's repo: https://github.com/XorTroll/Goldleaf/
Inside the repo, the `/Quark` directory contains the project and `/Quark.md` contains the install instructions.

---

I also added inheriting of `sourceRoot` to `buildMavenPackage`. This did not cause a rebuild of the other packages.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- quark-goldleaf

---

###### Notes:
I had to wrap the program twice:
- firstly, only the built `.jar` file , with its dependencies, applying `wrapGAppsHook`
- secondly, supplying the default `-cfgfile` flag

The reason for this double wrapping is that `wrapGAppsHook` changes the `makeWrapper` implementation, replacing it with `makeCWrapper`. The problem is that, for some reason, it can't resolve a path beginning with `~` correctly (no idea why).

Also, not sure whether this should be in application/misc or tools/misc. This is a really simple GUI so maybe it's better to put it into tools/misc

---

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243076
base-commit: bfa55aa7f95d58df8d319f7d5c3b4aa8fe5f868f
