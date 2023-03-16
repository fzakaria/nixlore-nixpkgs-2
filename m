From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] R: 4.2.2 -> 4.2.3
Date: Thu, 16 Mar 2023 21:23:21 +0000
Message-ID: <221546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221546
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

R bump to 4.2.3 with associated bump of CRAN/BioC packages. Awaiting hydra to check package tree:
https://hydra.nixos.org/jobset/nixpkgs/r-updates

nixpkgs-review finds a few broken packages:
```
7 packages failed to build:
python310Packages.cnvkit python310Packages.radian python311Packages.cnvkit python311Packages.radian radianWrapper sage sageWithDoc

20 packages built:
R diffoscope ocamlPackages.ocaml-r postgresql11Packages.plr postgresql12Packages.plr postgresql13Packages.plr postgresql14Packages.plr postgresql15Packages.plr python310Packages.rchitect python310Packages.rpy2 python311Packages.rchitect python311Packages.rpy2 quarto rWrapper rstudio rstudio-server rstudioServerWrapper rstudioWrapper spark spark_3_1
```

The new radian package is failing some tests @savyajha :
```
=========================== short test summary info ============================
FAILED tests/test_reticulate.py::test_multiline - Exception: value is
FAILED tests/test_reticulate.py::test_ctrl_d - Exception: value is
FAILED tests/test_reticulate.py::test_completion - Exception: value is
=================== 3 failed, 12 passed in 89.03s (0:01:29) ====================
```

Sage is failing but looks related:
```
error: builder for '/nix/store/wq833qal3jbiw0bw28bb926f0wx68da1-python3.10-sagelib-9.8.drv' failed with exit code 1;
       last 10 log lines:
       >     aliases[var + "CFLAGS"] = pkgconfig.cflags(lib).split()
       >   File "/nix/store/yvm2g5jdizgq7p7i5nfqidbwgxji9dyk-python3.10-pkgconfig-1.5.5/lib/python3.10/site-packages/pkgconfig/pkgconfig.py", line 144, in cflags
       >     _raise_if_not_exists(package)
       >   File "/nix/store/yvm2g5jdizgq7p7i5nfqidbwgxji9dyk-python3.10-pkgconfig-1.5.5/lib/python3.10/site-packages/pkgconfig/pkgconfig.py", line 103, in _raise_if_not_exists
       >     raise PackageNotFoundError(package)
       > pkgconfig.pkgconfig.PackageNotFoundError: libpng not found
       > ************************************************************************
       > Error building the Sage library
       > ************************************************************************
       > /nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
```

Pomegranate also has unrelated failures.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221546
base-commit: 54b3a83b4483d34daec601256769889bb11e0e81
