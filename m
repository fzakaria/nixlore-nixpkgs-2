From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribute_t?= =?utf-8?q?lDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 25 Feb 2023 21:52:02 +0000
Message-ID: <218331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Fix #167226 and probably make the evaluation faster and less memory hungry.

To explain what's happening, in the current TeX Live, a TeX package is (essentially) an attribute set `{ pkgs = [ ...]; }` where `pkgs` contains the derivations of the package itself ('run', 'doc', etc.), as well as its dependencies.

I am moving the dependencies away from `pkgs`. Thus, after this PR:
1. The arguments of `texlive.combine` **should** be attribute sets with attribute `.pkgs`, where `.pkgs` is a list of derivations that make up *a single TeX package*.
2. If a TeX package outside `texlive` wants to specify dependencies, it **should** have an attribute `.tlDeps` whose value is a list of other TeX packages (for the above meaning of TeX package).

This has various benefits, ~above all reduced memory usage because packages don't store their dependency tree anymore,~ and we can deal easily with cyclic dependencies. ~Hopefully OfBorg will confirm this.~ Edit: performance is unpredictable apparently (10% faster on my desktop, 5% slower on OfBorg).

The code is backward compatible, however, so user packages where `.pkgs` pulls dependencies should behave correctly. In the meanwhile, I have updated the few nixpkgs entries that create TeX packages so that they conform to the new behaviour.


PS: my goal is to remove `pkgs` altogether and assemble the fixed output derivations in a fake multi-output derivation, which will make `texlive.combine` a lot more obvious (basically identical to `buildEnv`).


###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218331
base-commit: 1640ce42a99f4d15190182cc9fcd85f97baed3e0
