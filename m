From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Sun, 26 Jul 2020 02:49:54 +0000
Message-ID: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Frequently for an analysis a package is required that isn't released on CRAN or bioconductor, but has a usable version on github. This PR adds the ability to integrate these packages with the `rPackages` set and adds two example packages https://github.com/jtimonen/lgpr and https://github.com/stan-dev/posterior. 

###### Things done

In order to do this I:

- Updated cran-packages.nix to ensure up to date dependencies
- Added a github-packages.nix file
- Modified generate-r-packages.R to accept the argument `github`
- When `github` is passed, a fixed list of github packages are traversed, using `nix-prefetch-git` to get the commit hash and sha256 for the current commit at HEAD. (This list is currently kept as an R vector in generate-R-packages.R, but could easily be made external as a text file).
- Modifies r-modules/default.nix to have a `deriveGithub` that constructs the homepage as the repo url and uses `fetchgit` to download the sources.
- Adds the github packages first to r-modules/default.nix so that a stable release on either bioconductor or CRAN would supersede the github version. 
- Tested with `nix-shell -p rPackages.posterior` works, `nix-shell -p rPackages.lgpr` fails to build due to failure to build `rPackages.StanHeaders`

---

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93883
base-commit: 328d59f9c32b42984bb23a06c373fae7bb06341d
