From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] savepagenow: ini at 1.1.1, topgrade: 6.5.0 -> 6.5.1, pythonPackages.xarray: 0.16.1 -> 0.16.2
Date: Tue, 16 Feb 2021 05:32:39 +0000
Message-ID: <113253.c779592766@nixpkgs.nixlore.dev>
In-Reply-To: <113253@nixpkgs.nixlore.dev>
References: <113253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113253#issuecomment-779592766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113253` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- python37Packages.arviz
- python37Packages.pymc3
- python38Packages.arviz
- python38Packages.pymc3
- python39Packages.arviz
- python39Packages.pymc3

  1 package failed to build and are new build failure:

- python39Packages.datashader: log was empty

28 packages built:

- cq-editor
- python37Packages.datashader
- python37Packages.ipydatawidgets
- python37Packages.osmpythontools
- python37Packages.pygmt
- python37Packages.spyder-kernels_0_5
- python37Packages.spyder_3
- python37Packages.traittypes
- python37Packages.wrf-python
- python37Packages.xarray
- python38Packages.datashader
- python38Packages.ipydatawidgets
- python38Packages.osmpythontools
- python38Packages.pygmt
- python38Packages.spyder-kernels_0_5
- python38Packages.spyder_3
- python38Packages.traittypes
- python38Packages.wrf-python
- python38Packages.xarray
- python39Packages.ipydatawidgets
- python39Packages.osmpythontools
- python39Packages.pygmt
- python39Packages.spyder-kernels_0_5
- python39Packages.traittypes
- python39Packages.wrf-python
- python39Packages.xarray
- savepagenow
- topgrade

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.datashader:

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

python37Packages.spyder_3:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.traittypes:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/traittypes/default.nix:29:5:
```
   |
29 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `scipy`.
Near pkgs/development/python-modules/traittypes/default.nix:9:3:
```
  |
9 | , scipy
  |   ^
```
python38Packages.datashader:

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

python38Packages.spyder_3:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.traittypes:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/traittypes/default.nix:29:5:
```
   |
29 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `scipy`.
Near pkgs/development/python-modules/traittypes/default.nix:9:3:
```
  |
9 | , scipy
  |   ^
```
python39Packages.datashader:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pandas-1.1.5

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

python39Packages.traittypes:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/traittypes/default.nix:29:5:
```
   |
29 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `scipy`.
Near pkgs/development/python-modules/traittypes/default.nix:9:3:
```
  |
9 | , scipy
  |   ^
```
