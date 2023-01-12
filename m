From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Thu, 12 Jan 2023 03:36:31 +0000
Message-ID: <210297.c1379769964@nixpkgs.nixlore.dev>
In-Reply-To: <210297@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#issuecomment-1379769964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two packages are providing parts to the `chip`module, and there are imports from one into the other. The packages are

- home-assistant-chip-core
- home-assistant-chip-clusters

In the test phase of `python-matter-server` the `home-assistant-chip-core` package tries to import bits that should be provided by `home-assistant-chip-clusters`, but it fails to find them.

In `python-matter-server` the `home-assistant-chip-clusters` package is propagated, and the `home-assistant-chip-core` package is optional and passed into `checkInputs`.
```pytb
_________________ ERROR collecting tests/server/test_server.py _________________
ImportError while importing test module '/build/source/tests/server/test_server.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/server/test_server.py:8: in <module>
    from chip.clusters import ClusterCommand
/nix/store/92n7kjlhvda17lnvnal47alnq4y5gw8y-python3.10-home-assistant-chip-core-2022.12.0/lib/python3.10/site-packages/chip/clusters/__init__.py:24: in <module>
    from . import Command
/nix/store/92n7kjlhvda17lnvnal47alnq4y5gw8y-python3.10-home-assistant-chip-core-2022.12.0/lib/python3.10/site-packages/chip/clusters/Command.py:26: in <module>
    from .ClusterObjects import ClusterCommand
E   ModuleNotFoundError: No module named 'chip.clusters.ClusterObjects'
=========================== short test summary info ============================
ERROR tests/server/test_server.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
```
When I create a nix-shell using `python3.withPackages (ps: with ps; [ home-assistant-chip-core home-assistant-chip-clusters ])` I can do the import just fine.
```shell
❯ nix-shell -I nixpkgs=$(pwd) -p "python3.withPackages (ps: with ps; [ home-assistant-chip-clusters home-assistant-chip-core ])"
this derivation will be built:
  /nix/store/j6hk7yk3vhkn7201ansy0ys7834zrd67-python3-3.10.9-env.drv
building '/nix/store/j6hk7yk3vhkn7201ansy0ys7834zrd67-python3-3.10.9-env.drv'...
created 466 symlinks in user environment
❯ python3
Python 3.10.9 (main, Dec  6 2022, 18:44:57) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from chip.clusters import ClusterCommand
>>> 
```
Why does it fail during check phase?
