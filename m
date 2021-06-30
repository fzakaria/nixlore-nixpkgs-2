From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netcdf4: build fails on aarch64-darwin
Date: Wed, 30 Jun 2021 03:10:17 +0000
Message-ID: <128717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128717
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The package builds but its tests fail, details below. This package is a prerequisite for `gdal`, `postgis` etc., which I'm trying to work towards building on M1.

**To Reproduce**
Steps to reproduce the behavior:
1. Start with `nixpkgs` `master` (currently 431ca399425b602de01c552efe29095dd138990d)
2. `nix-build --argstr localSystem aarch64-darwin -A python3Packages.netcdf4`

**Additional context**

Various test failures are reported, e.g.
```
*** testing nc_inq_varnatts ... ok
*** testing nc_inq_varndims ... ok
*** testing nc_inq_vartype ... ok
*** testing nc_get_var_text ...
        FAILURE at line 1393 of test_get.c: value read not that expected
        FAILURE at line 1393 of test_get.c: value read not that expected
        FAILURE at line 1393 of test_get.c: value read not that expected
        FAILURE at line 1393 of test_get.c: value read not that expected
        ### 4 FAILURES TESTING nc_get_var_text! ###
*** testing nc_get_var_uchar ... ok
*** testing nc_get_var_schar ... ok
```
```
*** testing nc_put_var_longlong ... ok
*** testing nc_put_var_ulonglong ... ok
*** testing nc_put_var1_text ...
        FAILURE at line 311 of test_put.c: Var value read not that expected
        FAILURE at line 311 of test_put.c: Var value read not that expected
        FAILURE at line 311 of test_put.c: Var value read not that expected
        FAILURE at line 311 of test_put.c: Var value read not that expected
        ### 4 FAILURES TESTING nc_put_var1_text! ###
```
```
*** testing nc_get_varm_longlong ... ok
*** testing nc_get_varm_ulonglong ... ok
*** testing nc_get_varm ...
        FAILURE at line 1605 of test_read.c: buf read not that expected
        FAILURE at line 1605 of test_read.c: buf read not that expected
        FAILURE at line 1605 of test_read.c: buf read not that expected
        FAILURE at line 1605 of test_read.c: buf read not that expected
        ### 4 FAILURES TESTING nc_get_varm! ###
*** testing nc_get_att_text ...
        FAILURE at line 10674 of test_get.c: value read not that expected
        ### 1 FAILURES TESTING nc_get_att_text! ###
```
**Notify maintainers**

**Metadata**
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.5.0, macOS 11.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(steve): `"darwin, nixpkgs-21.11pre297902.e8597594274"`
 - nixpkgs: `/Users/steve/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - "python3Packages.netcdf4"
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128717
