From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yoda: 1.8.5 -> 1.9.0
Date: Tue, 06 Apr 2021 06:53:26 +0000
Message-ID: <118645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118645
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release

* Add missing inline declarations to free IO functions.
* Add fillDim() methods to the Bin, Bin1D and Bin2D classes.
* Rename the Point getParentAO etc. to getParent, using the new
  Scatter base, and improve the accessor methods.
* Add Scatter base class to the Scatter classes, with rmPoints()
  implemented there.
* Add Binned and Fillable base classes, the former introducing the
  fillDim() method and rmBin(), and use them as ABCs for the
  counter, histo and profile types.
* Allow YODA's Python interface to read from StringIO and FileIO objects.
* Add rmPoint() and rmPoints() methods on all Scatter types.
* Change scaleDim() to scale() for points and scatters
* Remove ROOT5 compatibility, and handle 6.22 change in PyROOT.
* Fix out-of-source builds re. bash completions.
* Fixes to the Profile1D Python interface.
* Add <limits> header include to AnalysisObject.h to support GCC11
  (cf. http://gcc.gnu.org/gcc-11/porting_to.html)
* Restructure yodamerge to use pairwise merges, avoiding
  simultaneous loading of all the input files and greatly speeding
  up processing. Simultaneous simplification by replacement of
  yodamerge stacking functionality with yodastack.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118645
base-commit: c86f67bfb94c5c315421f782429343013faf1b33
