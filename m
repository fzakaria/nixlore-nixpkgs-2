From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: rename fetchPypi -> fetchFromPyPI
Date: Mon, 19 Apr 2021 20:27:34 +0000
Message-ID: <119896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119896
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This rename does two things:

1. Brings the capitization in line with the preferred capitization:
   PyPI is short for "Python Package Index" and references itself with
   this capitalized name.
2. Adds "From". This is for consistency with other fetchers, which use
   from when fetching from a central or default repository:
     * fetchFromGitHub
     * fetchFromGitLab
     * fetchFromSourcehut
     * etc.
   A fetcher without "From" is used for fetchers without a central or
   default repository:
     * fetchurl
     * fetchpatch
     * fetchgit
     * fetchzip
     * etc.
   Since PyPI has a central repository, it should use the first pattern.

NB. This is intended to be a 0-rebuild change, so while it affects a large amount of files it should not cause a mass rebuild.

###### TODO:

- [ ] Update release note
- [ ] Add alias with warning for old `fetchPypi`

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/119896
base-commit: 599ef79536b6f71e09a7f861ef05569e9ccd1d22
