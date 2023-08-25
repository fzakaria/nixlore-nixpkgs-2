From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Fri, 25 Aug 2023 19:06:11 +0000
Message-ID: <251434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Add appropriate `dev` outputs and setup hooks so that (most) TeX Live packages can be safely used as build inputs without combining them. This is a made possible by #250963. Draft because it is stacked on previous PRs, it causes a rebuild, and it requires at least `texlive.__pkgs` to stabilise – better yet if we wait until we have determined the new top level interface of `texlive`.

Example use case:

```nix
nativeBuildInputs = [ texlive.combined.scheme-small ] ++ (with texlive.__pkgs; [ libertinus-fonts a2ping ]);
```

Here safely means that if a package or one of its transitive dependencies causes a rebuild of the formats, then it causes an evaluation error when used as build input; hence
```nix
nativeBuildInputs = [ texlive.combined.scheme-small ] ++ (with texlive.__pkgs; [ collection-langitalian.dev ]);
# error: The TeX Live package 'collection-langitalian' and/or its dependencies cannot be used as a build input. Please add 'collection-langitalian' to texlive.combine instead.
```
Similarly, we stop evaluation for the format themselves:
```nix
nativeBuildInputs = [ texlive.combined.scheme-small ] ++ (with texlive.__pkgs; [ pdftex ]);
# error: The TeX Live package 'pdftex' and/or its dependencies cannot be used as a build input. Please add 'pdftex' to texlive.combine instead.
```
and for whichever packages we manually flagged as not `allowedAsBuildInput` (see `chktex`).

Font packages seem to work with (lua)latex, but not with xelatex of course, because of fontconfig.

#### TODOs
- documentation!
- a utility like `makeTeXHook`, for adding the setup hooks to non-TeX Live packages
- update `tests.texlive.binaries` to discover which binaries break outside of schemes (e.g. `chktex` fails badly)
- of course, this is all pending merge & stabilisation of `texlive.pkgs`

## Things done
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251434
base-commit: 3fabe187426a3c69899b09347a11a6ec2c01e3a0
