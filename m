From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] fltk1{3,4}: refactor
Date: Tue, 09 Jun 2020 14:47:21 +0000
Message-ID: <89929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89929
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs more comprehensive testing of packages depending on FLTK & which `propagatedBuildInputs` are actually needed. Feedback on whether to keep this attribute-per-option approach or switch to some dynamic attribute name -> CMake option conversion would be great.

###### Motivation for this change
- FLTK versions are split into duplicate derivations
- src uses an deprecated source location
- build is missing alot of the available options
- has no maintainer one could bother about this

###### Things done
- Main derivation logic combined into 1 generic.nix with versions calling it, inspired by `boost`
- moved to CMake
- ~~added all cmake options via attributes that versions can override as needed~~ not all, only some useful ones
- updated 1.4.x to master (no fixed release yet)
- formatted with `nixpkgs-fmt`

~~CMake generates shared libraries with an extra suffix by default, patches *-0001-*
as based on upstream PR https://github.com/fltk/fltk/pull/21 fix this.
CMake switch breaks fltk-config generation, partly addressed in *-0002-*
patches. Hard references to CC and CXX used at FLTK compile time remain,
needs more patching post-build.
Some of the propagatedBuildInputs might not be required, I tested some FLTK
applications with only xorgproto and encountered no problems.
PDF documentation errors, no clue how to fix (uses `texlive` and some more stuff)~~

See comment for in-between assessments.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89929
base-commit: 5a95722d0be0429ecdbaecb1deab7faf45da2f0d
