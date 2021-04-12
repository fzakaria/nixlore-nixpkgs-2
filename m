From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.9 - pandas on MacOS fails to install
Date: Mon, 12 Apr 2021 21:11:55 +0000
Message-ID: <119264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119264
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pandas (Python 3.9) fails to build/install on MacOS (x86_64-darwin) due to failing test suite.
```
«derivation /nix/store/sjfwhrjyx1il7l8y7xkq279qrjj8vbi0-python3.9-pandas-1.1.5.drv»
```
**To Reproduce**
Steps to reproduce the behavior:
```
nix-shell -p "python39.withPackages(ps: [ps.pandas])"
```
**Expected behavior**
I would expect the prebuilt version of pandas for x86_64-darwin to either exist in the Nix cache, or build and install successfully.

**Screenshots**
```
=================================== FAILURES ===================================
__________________________ TestAccessor.test_from_coo __________________________

self = <pandas.tests.arrays.sparse.test_array.TestAccessor object at 0x168c4f8b0>

    @td.skip_if_no_scipy
    def test_from_coo(self):
        import scipy.sparse

        row = [0, 3, 1, 0]
        col = [0, 3, 1, 2]
        data = [4, 5, 7, 9]
        sp_array = scipy.sparse.coo_matrix((data, (row, col)))
        result = pd.Series.sparse.from_coo(sp_array)

        index = pd.MultiIndex.from_arrays([[0, 0, 1, 3], [0, 2, 1, 3]])
        expected = pd.Series([4, 9, 7, 5], index=index, dtype="Sparse[int]")
>       tm.assert_series_equal(result, expected)
E       AssertionError: Attributes of Series are different
E
E       Attribute "dtype" are different
E       [left]:  Sparse[float64, nan]
E       [right]: Sparse[int64, 0]

tests/arrays/sparse/test_array.py:1196: AssertionError
=============================== warnings summary ===============================
```
```
=========================== short test summary info ============================
FAILED tests/arrays/sparse/test_array.py::TestAccessor::test_from_coo - Asser...
= 1 failed, 50640 passed, 4008 skipped, 18301 deselected, 551 xfailed, 6 xpassed, 81 warnings in 437.66s (0:07:17) =
builder for '/nix/store/sjfwhrjyx1il7l8y7xkq279qrjj8vbi0-python3.9-pandas-1.1.5.drv' failed with exit code 1
cannot build derivation '/nix/store/g2q6dzr2npnj4w5zclq3mvnrlsymczij-python3-3.9.2-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g2q6dzr2npnj4w5zclq3mvnrlsymczij-python3-3.9.2-env.drv' failed
```
**Notify maintainers**
@7c6f434c
@FRidh
@knedlsepp

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(tobias): `"darwin, nixpkgs-21.05pre273332.5df05c902cd"`
 - nixpkgs: `/Users/tobias/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119264
