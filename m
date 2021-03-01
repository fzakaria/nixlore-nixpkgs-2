From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.numba: 0.51.0 -> 0.52.0
Date: Mon, 01 Mar 2021 15:53:03 +0000
Message-ID: <114572.c788057282@nixpkgs.nixlore.dev>
In-Reply-To: <114572@nixpkgs.nixlore.dev>
References: <114572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114572#issuecomment-788057282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114572` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

12 packages marked as broken and skipped:

- python37Packages.arviz
- python37Packages.dftfit
- python37Packages.pygbm
- python37Packages.pymc3
- python38Packages.arviz
- python38Packages.dftfit
- python38Packages.pygbm
- python38Packages.pymc3
- python39Packages.arviz
- python39Packages.dftfit
- python39Packages.pygbm
- python39Packages.pymc3

  8 packages failed to build and already failed to build on hydra master:

- python37Packages.shap: plain log <https://termbin.com/ncgk>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/6ecaebc504cd0dec5c8475186c909e9b/raw/index.html>
- python38Packages.shap: plain log <https://termbin.com/q87an>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/d955ec4d5ae05e846e37963cd655139a/raw/index.html>
- python39Packages.awkward: log was empty
- python39Packages.clifford: log was empty
- python39Packages.datashader: log was empty
- python39Packages.pynndescent: log was empty
- python39Packages.shap: log was empty
- python39Packages.stumpy: log was empty

  13 packages failed to build and are new build failures:

- python39Packages.dask-ml: log was empty
- python39Packages.fastparquet: log was empty
- python39Packages.graspologic: log was empty
- python39Packages.gumath: log was empty
- python39Packages.hyppo: log was empty
- python39Packages.librosa: log was empty
- python39Packages.numba: plain log <https://termbin.com/1k4v>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/fe7d5e6f901517713a0e23830ff296d7/raw/index.html>
- python39Packages.pygmo: log was empty
- python39Packages.resampy: log was empty
- python39Packages.sparse: log was empty
- python39Packages.stytra: log was empty
- python39Packages.tensorly: log was empty
- python39Packages.timezonefinder: log was empty

41 packages built:

- python37Packages.awkward
- python37Packages.clifford
- python37Packages.dask-ml
- python37Packages.datashader
- python37Packages.fastparquet
- python37Packages.graspologic
- python37Packages.gumath
- python37Packages.hyppo
- python37Packages.librosa
- python37Packages.llvmlite
- python37Packages.numba
- python37Packages.phik
- python37Packages.pygmo
- python37Packages.pynndescent
- python37Packages.resampy
- python37Packages.sparse
- python37Packages.stumpy
- python37Packages.stytra
- python37Packages.tensorly
- python37Packages.timezonefinder
- python38Packages.awkward
- python38Packages.clifford
- python38Packages.dask-ml
- python38Packages.datashader
- python38Packages.fastparquet
- python38Packages.graspologic
- python38Packages.gumath
- python38Packages.hyppo
- python38Packages.librosa
- python38Packages.llvmlite
- python38Packages.numba
- python38Packages.phik
- python38Packages.pygmo
- python38Packages.pynndescent
- python38Packages.resampy
- python38Packages.sparse
- python38Packages.stumpy
- python38Packages.stytra
- python38Packages.tensorly
- python38Packages.timezonefinder
- python39Packages.llvmlite

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.datashader:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-pandas-1.1.5

Near pkgs/development/python-modules/datashader/default.nix:68:3:
```
   |
68 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/datashader/default.nix:47:3:
```
   |
47 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python37Packages.llvmlite:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '-static-libstdc++' doesn't match anything in file 'ffi/Makefile.linux'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-static-libstdc++' doesn't match anything in file 'ffi/Makefile.linux'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python37Packages.phik:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pygmo:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.resampy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/resampy/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.stytra:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/stytra/default.nix:82:5:
```
   |
82 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.tensorly:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-nose-1.3.7

Near pkgs/development/python-modules/tensorly/default.nix:28:3:
```
   |
28 |   checkInputs = [ pytest nose pytorch ];
   |   ^
```
Near pkgs/development/python-modules/tensorly/default.nix:25:3:
```
   |
25 |   propagatedBuildInputs = [ numpy scipy sparse ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python37Packages.timezonefinder:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/timezonefinder/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.datashader:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pandas-1.1.5

Near pkgs/development/python-modules/datashader/default.nix:68:3:
```
   |
68 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/datashader/default.nix:47:3:
```
   |
47 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python38Packages.llvmlite:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '-static-libstdc++' doesn't match anything in file 'ffi/Makefile.linux'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-static-libstdc++' doesn't match anything in file 'ffi/Makefile.linux'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python38Packages.phik:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pygmo:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.resampy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/resampy/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.stytra:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/stytra/default.nix:82:5:
```
   |
82 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.tensorly:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-nose-1.3.7

Near pkgs/development/python-modules/tensorly/default.nix:28:3:
```
   |
28 |   checkInputs = [ pytest nose pytorch ];
   |   ^
```
Near pkgs/development/python-modules/tensorly/default.nix:25:3:
```
   |
25 |   propagatedBuildInputs = [ numpy scipy sparse ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python38Packages.timezonefinder:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/timezonefinder/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.datashader:

python39Packages.llvmlite:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '-static-libstdc++' doesn't match anything in file 'ffi/Makefile.linux'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-static-libstdc++' doesn't match anything in file 'ffi/Makefile.linux'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.pygmo:

python39Packages.resampy:

python39Packages.stytra:

python39Packages.tensorly:

python39Packages.timezonefinder:
