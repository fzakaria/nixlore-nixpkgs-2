From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:18:48 +0000
Message-ID: <108022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It is very likely that `cmake` should be in `nativeBuildInputs` rather than `buildInputs`, which would matter when cross-compiling, `cmake` should be built on the build platform but not the host.

Additionally I am performing minor changes to the expressions that should not change the outcome, for instance

- `pkgconfig` -> `pkg-config`
- `fetchFromGit` -> `fetchFromGitHub`
- adding missing license
- `gpl(2|3)` -> `gpl(2|3)(Only|Plus)`
- remove `enableParallelBuilding = true` (already defaults to true when using cmake)

Edit: after seeing the affected packages approach 1000+ I have made much more conservative changes, future PRs should be done to check if packages like `flex`, `bison`, `doxygen` etc. are placed in the correct inputs list.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108022
base-commit: 54ab07c1fe4e39c5a84834f85300c63e3809ac2d
