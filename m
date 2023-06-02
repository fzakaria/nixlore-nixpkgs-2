From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure on aarch64-darwin: python311Packages.pylsp-mypy
Date: Fri, 02 Jun 2023 14:57:44 +0000
Message-ID: <235603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235603
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Builds ok on x86_64, but on aarch64-darwin it hangs every time at [`pytestRemoveBytecodePhase`](https://github.com/NixOS/nixpkgs/blob/37a6711c1aaca0d1fbb4840222afc0ac4ae6f79b/pkgs/development/python-modules/pytest/default.nix#L73)

Steps to reproduce the behavior:
1. `nix build --print-build-logs github:nixos/nixpkgs#python311Packages.pylsp-mypy`

### Build log
```
$ nix build --print-build-logs github:nixos/nixpkgs#python311Packages.pylsp-mypy
[0.0 MiB DL] downloading 'https://api.github.com/repos/nixos/nixpkgs/tarball/0902958046e3acadf9e82db2f70e423ff65fb1c5'[0.0 MiB DL] downloading 'https://api.github.com/repos/nixos/nixpkgs/tarball/0902958046e3acadf9e82db2f70e423ff65fb1c5'
python3.11-pylsp-mypy> Sourcing python-remove-tests-dir-hook
python3.11-pylsp-mypy> Sourcing python-catch-conflicts-hook.sh
python3.11-pylsp-mypy> Sourcing python-remove-bin-bytecode-hook.sh
python3.11-pylsp-mypy> Sourcing setuptools-build-hook
python3.11-pylsp-mypy> Using setuptoolsBuildPhase
python3.11-pylsp-mypy> Using setuptoolsShellHook
python3.11-pylsp-mypy> Sourcing pip-install-hook
python3.11-pylsp-mypy> Using pipInstallPhase
python3.11-pylsp-mypy> Sourcing python-imports-check-hook.sh
python3.11-pylsp-mypy> Using pythonImportsCheckPhase
python3.11-pylsp-mypy> Sourcing python-namespaces-hook
python3.11-pylsp-mypy> Sourcing python-catch-conflicts-hook.sh
python3.11-pylsp-mypy> Sourcing setuptools-check-hook
python3.11-pylsp-mypy> Using setuptoolsCheckPhase
python3.11-pylsp-mypy> Sourcing pytest-check-hook
python3.11-pylsp-mypy> Using pytestCheckPhase
python3.11-pylsp-mypy> Removing setuptoolsCheckPhase
python3.11-pylsp-mypy> unpacking sources
python3.11-pylsp-mypy> unpacking source archive /nix/store/bxgq6g3vvfalbz0y3y014rfmfdryffp1-source
python3.11-pylsp-mypy> source root is source
python3.11-pylsp-mypy> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/test/test_plugin.py
python3.11-pylsp-mypy> patching sources
python3.11-pylsp-mypy> updateAutotoolsGnuConfigScriptsPhase
python3.11-pylsp-mypy> configuring
python3.11-pylsp-mypy> no configure script, doing nothing
python3.11-pylsp-mypy> building
python3.11-pylsp-mypy> Executing setuptoolsBuildPhase
python3.11-pylsp-mypy> running bdist_wheel
python3.11-pylsp-mypy> running build
python3.11-pylsp-mypy> running build_py
python3.11-pylsp-mypy> creating build
python3.11-pylsp-mypy> creating build/lib
python3.11-pylsp-mypy> creating build/lib/pylsp_mypy
python3.11-pylsp-mypy> copying pylsp_mypy/_version.py -> build/lib/pylsp_mypy
python3.11-pylsp-mypy> copying pylsp_mypy/__init__.py -> build/lib/pylsp_mypy
python3.11-pylsp-mypy> copying pylsp_mypy/plugin.py -> build/lib/pylsp_mypy
python3.11-pylsp-mypy> /nix/store/mjly929a0sb86v2mcjdj1h47b537yfps-python3.11-setuptools-67.4.0/lib/python3.11/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
python3.11-pylsp-mypy>   warnings.warn(
python3.11-pylsp-mypy> installing to build/bdist.macosx-11.0-arm64/wheel
python3.11-pylsp-mypy> running install
python3.11-pylsp-mypy> running install_lib
python3.11-pylsp-mypy> creating build/bdist.macosx-11.0-arm64
python3.11-pylsp-mypy> creating build/bdist.macosx-11.0-arm64/wheel
python3.11-pylsp-mypy> creating build/bdist.macosx-11.0-arm64/wheel/pylsp_mypy
python3.11-pylsp-mypy> copying build/lib/pylsp_mypy/_version.py -> build/bdist.macosx-11.0-arm64/wheel/pylsp_mypy
python3.11-pylsp-mypy> copying build/lib/pylsp_mypy/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/pylsp_mypy
python3.11-pylsp-mypy> copying build/lib/pylsp_mypy/plugin.py -> build/bdist.macosx-11.0-arm64/wheel/pylsp_mypy
python3.11-pylsp-mypy> running install_egg_info
python3.11-pylsp-mypy> running egg_info
python3.11-pylsp-mypy> creating pylsp_mypy.egg-info
python3.11-pylsp-mypy> writing pylsp_mypy.egg-info/PKG-INFO
python3.11-pylsp-mypy> writing dependency_links to pylsp_mypy.egg-info/dependency_links.txt
python3.11-pylsp-mypy> writing entry points to pylsp_mypy.egg-info/entry_points.txt
python3.11-pylsp-mypy> writing requirements to pylsp_mypy.egg-info/requires.txt
python3.11-pylsp-mypy> writing top-level names to pylsp_mypy.egg-info/top_level.txt
python3.11-pylsp-mypy> writing manifest file 'pylsp_mypy.egg-info/SOURCES.txt'
python3.11-pylsp-mypy> reading manifest file 'pylsp_mypy.egg-info/SOURCES.txt'
python3.11-pylsp-mypy> reading manifest template 'MANIFEST.in'
python3.11-pylsp-mypy> adding license file 'LICENSE'
python3.11-pylsp-mypy> writing manifest file 'pylsp_mypy.egg-info/SOURCES.txt'
python3.11-pylsp-mypy> Copying pylsp_mypy.egg-info to build/bdist.macosx-11.0-arm64/wheel/pylsp_mypy-0.6.6-py3.11.egg-info
python3.11-pylsp-mypy> running install_scripts
python3.11-pylsp-mypy> creating build/bdist.macosx-11.0-arm64/wheel/pylsp_mypy-0.6.6.dist-info/WHEEL
python3.11-pylsp-mypy> creating 'dist/pylsp_mypy-0.6.6-py3-none-any.whl' and adding 'build/bdist.macosx-11.0-arm64/wheel' to it
python3.11-pylsp-mypy> adding 'pylsp_mypy/__init__.py'
python3.11-pylsp-mypy> adding 'pylsp_mypy/_version.py'
python3.11-pylsp-mypy> adding 'pylsp_mypy/plugin.py'
python3.11-pylsp-mypy> adding 'pylsp_mypy-0.6.6.dist-info/LICENSE'
python3.11-pylsp-mypy> adding 'pylsp_mypy-0.6.6.dist-info/METADATA'
python3.11-pylsp-mypy> adding 'pylsp_mypy-0.6.6.dist-info/WHEEL'
python3.11-pylsp-mypy> adding 'pylsp_mypy-0.6.6.dist-info/entry_points.txt'
python3.11-pylsp-mypy> adding 'pylsp_mypy-0.6.6.dist-info/top_level.txt'
python3.11-pylsp-mypy> adding 'pylsp_mypy-0.6.6.dist-info/RECORD'
python3.11-pylsp-mypy> removing build/bdist.macosx-11.0-arm64/wheel
python3.11-pylsp-mypy> Finished executing setuptoolsBuildPhase
python3.11-pylsp-mypy> installing
python3.11-pylsp-mypy> Executing pipInstallPhase
python3.11-pylsp-mypy> /private/tmp/nix-build-python3.11-pylsp-mypy-0.6.6.drv-0/source/dist /private/tmp/nix-build-python3.11-pylsp-mypy-0.6.6.drv-0/source
python3.11-pylsp-mypy> Processing ./pylsp_mypy-0.6.6-py3-none-any.whl
python3.11-pylsp-mypy> Requirement already satisfied: python-lsp-server>=1.7.0 in /nix/store/zfgrps69fvgk95xigxy81ihg1n4kfivb-python3.11-python-lsp-server-1.7.2/lib/python3.11/site-packages (from pylsp-mypy==0.6.6) (1.7.2)
python3.11-pylsp-mypy> Requirement already satisfied: mypy in /nix/store/bkapclbl488ya4sa3fis3gznqm150yh3-python3.11-mypy-1.0.1/lib/python3.11/site-packages (from pylsp-mypy==0.6.6) (1.0.1)
python3.11-pylsp-mypy> Requirement already satisfied: jedi<0.19.0,>=0.17.2 in /nix/store/v4y18dyi64l9fdn9cvhaz356ni708cm7-python3.11-jedi-0.18.2/lib/python3.11/site-packages (from python-lsp-server>=1.7.0->pylsp-mypy==0.6.6) (0.18.2)
python3.11-pylsp-mypy> Requirement already satisfied: python-lsp-jsonrpc>=1.0.0 in /nix/store/346i0cx5lh4c8h92iq4322g9aw3b0s7c-python3.11-python-lsp-jsonrpc-1.0.0/lib/python3.11/site-packages (from python-lsp-server>=1.7.0->pylsp-mypy==0.6.6) (1.0.0)
python3.11-pylsp-mypy> Requirement already satisfied: pluggy>=1.0.0 in /nix/store/2yihp8ppxb8pcapca039jz49pn5dm87g-python3.11-pluggy-1.0.0/lib/python3.11/site-packages (from python-lsp-server>=1.7.0->pylsp-mypy==0.6.6) (1.0.0)
python3.11-pylsp-mypy> Requirement already satisfied: docstring-to-markdown in /nix/store/5f1aqr156z35dyxf2q3w8ha1lwrz5acs-python3.11-docstring-to-markdown-0.12/lib/python3.11/site-packages (from python-lsp-server>=1.7.0->pylsp-mypy==0.6.6) (0.12)
python3.11-pylsp-mypy> Requirement already satisfied: ujson>=3.0.0 in /nix/store/zxybc5gdapm13mccivli2l4mh2dwwdzk-python3.11-ujson-5.7.0/lib/python3.11/site-packages (from python-lsp-server>=1.7.0->pylsp-mypy==0.6.6) (5.7.0)
python3.11-pylsp-mypy> Requirement already satisfied: setuptools>=39.0.0 in /nix/store/mjly929a0sb86v2mcjdj1h47b537yfps-python3.11-setuptools-67.4.0/lib/python3.11/site-packages (from python-lsp-server>=1.7.0->pylsp-mypy==0.6.6) (67.4.0.post0)
python3.11-pylsp-mypy> Requirement already satisfied: typing-extensions>=3.10 in /nix/store/52ygya6fjmghhk9mgq213m7va3baxz67-python3.11-typing-extensions-4.5.0/lib/python3.11/site-packages (from mypy->pylsp-mypy==0.6.6) (4.5.0)
python3.11-pylsp-mypy> Requirement already satisfied: mypy-extensions>=0.4.3 in /nix/store/376mjllz9aq32dyis91h1sjwjcwzrikx-python3.11-mypy-extensions-0.4.3/lib/python3.11/site-packages (from mypy->pylsp-mypy==0.6.6) (0.4.3)
python3.11-pylsp-mypy> Requirement already satisfied: parso<0.9.0,>=0.8.0 in /nix/store/panfy38my0yxymz82ki5kjd24r4mrlyq-python3.11-parso-0.8.3/lib/python3.11/site-packages (from jedi<0.19.0,>=0.17.2->python-lsp-server>=1.7.0->pylsp-mypy==0.6.6) (0.8.3)
python3.11-pylsp-mypy> Installing collected packages: pylsp-mypy
python3.11-pylsp-mypy> Successfully installed pylsp-mypy-0.6.6
python3.11-pylsp-mypy> /private/tmp/nix-build-python3.11-pylsp-mypy-0.6.6.drv-0/source
python3.11-pylsp-mypy> Finished executing pipInstallPhase
python3.11-pylsp-mypy> pythonOutputDistPhase
python3.11-pylsp-mypy> Executing pythonOutputDistPhase
python3.11-pylsp-mypy> Finished executing pythonOutputDistPhase
python3.11-pylsp-mypy> post-installation fixup
python3.11-pylsp-mypy> checking for references to /private/tmp/nix-build-python3.11-pylsp-mypy-0.6.6.drv-0/ in /nix/store/l4rc5q55fbcqb8cp96nzpbd32pjlim0g-python3.11-pylsp-mypy-0.6.6...
python3.11-pylsp-mypy> patching script interpreter paths in /nix/store/l4rc5q55fbcqb8cp96nzpbd32pjlim0g-python3.11-pylsp-mypy-0.6.6
python3.11-pylsp-mypy> stripping (with command strip and flags -S) in  /nix/store/l4rc5q55fbcqb8cp96nzpbd32pjlim0g-python3.11-pylsp-mypy-0.6.6/lib
python3.11-pylsp-mypy> checking for references to /private/tmp/nix-build-python3.11-pylsp-mypy-0.6.6.drv-0/ in /nix/store/h8kiic8nknpafb8zspc2yrwbj5y5kym3-python3.11-pylsp-mypy-0.6.6-dist...
python3.11-pylsp-mypy> patching script interpreter paths in /nix/store/h8kiic8nknpafb8zspc2yrwbj5y5kym3-python3.11-pylsp-mypy-0.6.6-dist
python3.11-pylsp-mypy> Executing pythonRemoveTestsDir
python3.11-pylsp-mypy> Finished executing pythonRemoveTestsDir
python3.11-pylsp-mypy> running install tests
python3.11-pylsp-mypy> no Makefile or custom installCheckPhase, doing nothing
python3.11-pylsp-mypy> pythonCatchConflictsPhase
python3.11-pylsp-mypy> pythonRemoveBinBytecodePhase
python3.11-pylsp-mypy> pythonImportsCheckPhase
python3.11-pylsp-mypy> Executing pythonImportsCheckPhase
python3.11-pylsp-mypy> Check whether the following modules can be imported: pylsp_mypy
python3.11-pylsp-mypy> pytestCheckPhase
python3.11-pylsp-mypy> Executing pytestCheckPhase
python3.11-pylsp-mypy> ============================= test session starts ==============================
python3.11-pylsp-mypy> platform darwin -- Python 3.11.3, pytest-7.2.1, pluggy-1.0.0
python3.11-pylsp-mypy> rootdir: /private/tmp/nix-build-python3.11-pylsp-mypy-0.6.6.drv-0/source
python3.11-pylsp-mypy> collected 14 items / 1 deselected / 13 selected
python3.11-pylsp-mypy> test/test_plugin.py .............                                        [100%]
python3.11-pylsp-mypy> ====================== 13 passed, 1 deselected in 10.73s =======================
python3.11-pylsp-mypy> Finished executing pytestCheckPhase
python3.11-pylsp-mypy> pytestcachePhase
python3.11-pylsp-mypy> pytestRemoveBytecodePhase
[1/0/1 built, 37.1 MiB DL] building python3.11-pylsp-mypy-0.6.6 (pytestRemoveBytecodePhase)
# hangs here indefinitely, I've waited 10+ hours
```
### Additional context

I'm surprised not to see other issues about this as it seems to be logic contained in a major package (pytest), so I wonder if it's a problem local to my system. I tried rerunning after `nix store delete nixpkgs#python3Packages.pylsp-mypy` and `nix store verify --all` and outcome was the same.

### Notify maintainers

@cpcloud

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/7q2y0jn33xijk9qn5v927vsc03csfjdp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235603
