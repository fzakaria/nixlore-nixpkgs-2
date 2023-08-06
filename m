From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python interpreter ignores `.pth` in certain circumstances on current unstable
Date: Sun, 06 Aug 2023 18:32:08 +0000
Message-ID: <247555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247555
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently under nix, the Python interpreter seems to ignore `.pth` files in nix-shell.

Given the following project structure:
```console
$ tree ./
./
├── default.nix
├── pyproject.toml
└── src
    └── pthignr
        ├── __init__.py
        └── cli.py

$ cat default.nix 
let
  pkgs = import (builtins.fetchTarball {  # nixpkgs-unstable at time of writing
    url = "https://github.com/NixOS/nixpkgs/archive/0bab81e6319eb418e1509fe4b88401a022f3bf99.tar.gz";
    sha256 = "0ijw6w81id6ashkdf1n1yd1pf5livi2m4i318hffkf5615y5l9r4";
  }) { config = {}; overlays = []; };
in
with pkgs; python3.pkgs.buildPythonApplication {
  name = "pthignr";
  src = ./.;
  format = "pyproject";
  propagatedBuildInputs = with python3.pkgs; [ setuptools ];
}

$ cat pyproject.toml
[build-system]
requires = ["setuptools"]
build-backend = "setuptools.build_meta"

[project]
name = "pthignr"
version = "0.0.1"
requires-python = ">=3.10"

[project.scripts]
ignr = "pthignr.cli:start"


$ cat src/pthignr/__init__.py
print(f"well, hello from {__file__} ({__package__})")

$ cat src/pthignr/cli.py
def start() :
    print(f"regards from {__file__} ({__package__})")
```
Running the console script defined in `pyproject.toml` in nix-shell results in the following error:
```console
$ nix-shell
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Executing pipShellHook
Obtaining file:///home/confus/devel/python/pthignr
  Checking if build backend supports build_editable ... done
  Preparing editable metadata (pyproject.toml) ... done
Building wheels for collected packages: pthignr
  Building editable for pthignr (pyproject.toml) ... done
  Created wheel for pthignr: filename=pthignr-0.0.1-0.editable-py3-none-any.whl size=1421 sha256=88ead037ebb49eee187909d8d4229b563531797e97b64d22d41681fa4572c8d3
  Stored in directory: /run/user/1000/pip-ephem-wheel-cache-3gx09i80/wheels/41/bd/c0/b1993162e00c3724bd4885dec8aad91de3398c32fac4de7af1
Successfully built pthignr
Installing collected packages: pthignr
Successfully installed pthignr-0.0.1
Finished executing pipShellHook

[nix-shell:~/devel/python/pthignr]$ which ignr
/run/user/1000/tmp.xmiY8JX1Vx/bin/ignr

[nix-shell:~/devel/python/pthignr]$ cat /run/user/1000/tmp.xmiY8JX1Vx/lib/python3.10/site-packages/__editable__.pthignr-0.0.1.pth
/home/confus/devel/python/pthignr/src

[nix-shell:~/devel/python/pthignr]$ ignr
Traceback (most recent call last):
  File "/run/user/1000/tmp.xmiY8JX1Vx/bin/ignr", line 5, in <module>
    from pthignr.cli import start
ModuleNotFoundError: No module named 'pthignr'
```
This is because the `.pth` in the `$tmp_path` created by [pipShellHook](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/development/interpreters/python/hooks/pip-build-hook.sh#L27) seems to be wholly ignored by the python interpreter.

If I hack the resulting shell script in `$tmp_pth/bin/ignr` to print `sys.path` and append the source path, one can cleary see the correct site-packages containing the (ignored) `.pth` file. Adding the source path confirms, that it is really just the missing import path, that causes the problem.
```console
[nix-shell:~/devel/python/pthignr]$ cat $tmp_path/bin/ignr
#!/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/bin/python3.10
# -*- coding: utf-8 -*-
import re
import sys

# HACK
print("\n".join(sys.path))
sys.path.append("/home/confus/devel/python/pthignr/src")   # the source directory
# END HACK

from pthignr.cli import start
if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])
    sys.exit(start())

[nix-shell:~/devel/python/pthignr]$ ignr
/run/user/1000/tmp.xmiY8JX1Vx/bin
/run/user/1000/tmp.xmiY8JX1Vx/lib/python3.10/site-packages
/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/site-packages
/nix/store/hlv2dcs318ka1p9wv4gqh7z77q5m8zm9-python3.10-pip-23.0.1/lib/python3.10/site-packages
/nix/store/17vhwqkb632ldn6p4vlrj93xbv9lhq9c-python3.10-wheel-0.38.4/lib/python3.10/site-packages
/nix/store/w453w4jw22kf20x0yv8dg08p4gima8mv-python3.10-setuptools-67.4.0/lib/python3.10/site-packages
/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python310.zip
/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10
/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/lib-dynload
well, hello from /home/confus/devel/python/pthignr/src/pthignr/__init__.py (pthignr)
regards from /home/confus/devel/python/pthignr/src/pthignr/cli.py (pthignr)
```
That also probably means that https://github.com/NixOS/nixpkgs/commit/7a65bb76f1db44f8af6e13d81d13f41d69fb1948 as mentioned in https://github.com/NixOS/nixpkgs/issues/108525 only partially fixed the issue or we have a regression. @fzakaria found this behavior and opened a [discourse thread](https://discourse.nixos.org/t/nix-shell-buildpythonpackage-pyproject-toml-does-not-seem-to-give-editable-installation-correctly/31180/10).

Ping: @FRidh @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247555
