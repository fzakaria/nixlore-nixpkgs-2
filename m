From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.10-resampy
Date: Thu, 10 Aug 2023 14:19:05 +0000
Message-ID: <248363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248363
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python310Packages.resampy

### Build log
```
Requirement already satisfied: numpy>=1.17 in /nix/store/2i3fwg245wkgfcfyibvis2dkcnqccy6s-python3.10-numpy-1.25.1/lib/python3.10/site-packages (from resampy==0.4.2) (1.25.1)
ERROR: Could not find a version that satisfies the requirement numba>=0.53 (from resampy) (from versions: none)
ERROR: No matching distribution found for numba>=0.53

error: builder for '/nix/store/7wr9np619iylylww86mcv1d2b4qi4siq-python3.10-resampy-0.4.2.drv' failed with exit code 1;
       last 50 log lines:
       > running install
       > running install_lib
       > creating build/bdist.linux-x86_64
       > creating build/bdist.linux-x86_64/wheel
       > creating build/bdist.linux-x86_64/wheel/resampy
       > copying build/lib/resampy/__init__.py -> build/bdist.linux-x86_64/wheel/resampy
       > copying build/lib/resampy/core.py -> build/bdist.linux-x86_64/wheel/resampy
       > copying build/lib/resampy/filters.py -> build/bdist.linux-x86_64/wheel/resampy
       > copying build/lib/resampy/interpn.py -> build/bdist.linux-x86_64/wheel/resampy
       > copying build/lib/resampy/version.py -> build/bdist.linux-x86_64/wheel/resampy
       > creating build/bdist.linux-x86_64/wheel/resampy/data
       > copying build/lib/resampy/data/kaiser_best.npz -> build/bdist.linux-x86_64/wheel/resampy/data
       > copying build/lib/resampy/data/kaiser_fast.npz -> build/bdist.linux-x86_64/wheel/resampy/data
       > running install_egg_info
       > running egg_info
       > creating resampy.egg-info
       > writing resampy.egg-info/PKG-INFO
       > writing dependency_links to resampy.egg-info/dependency_links.txt
       > writing requirements to resampy.egg-info/requires.txt
       > writing top-level names to resampy.egg-info/top_level.txt
       > writing manifest file 'resampy.egg-info/SOURCES.txt'
       > reading manifest file 'resampy.egg-info/SOURCES.txt'
       > adding license file 'LICENSE.md'
       > writing manifest file 'resampy.egg-info/SOURCES.txt'
       > Copying resampy.egg-info to build/bdist.linux-x86_64/wheel/resampy-0.4.2-py3.10.egg-info
       > running install_scripts
       > creating build/bdist.linux-x86_64/wheel/resampy-0.4.2.dist-info/WHEEL
       > creating 'dist/resampy-0.4.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
       > adding 'resampy/__init__.py'
       > adding 'resampy/core.py'
       > adding 'resampy/filters.py'
       > adding 'resampy/interpn.py'
       > adding 'resampy/version.py'
       > adding 'resampy/data/kaiser_best.npz'
       > adding 'resampy/data/kaiser_fast.npz'
       > adding 'resampy-0.4.2.dist-info/LICENSE.md'
       > adding 'resampy-0.4.2.dist-info/METADATA'
       > adding 'resampy-0.4.2.dist-info/WHEEL'
       > adding 'resampy-0.4.2.dist-info/top_level.txt'
       > adding 'resampy-0.4.2.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./resampy-0.4.2-py3-none-any.whl
       > Requirement already satisfied: numpy>=1.17 in /nix/store/2i3fwg245wkgfcfyibvis2dkcnqccy6s-python3.10-numpy-1.25.1/lib/python3.10/site-packages (from resampy==0.4.2) (1.25.1)
       > ERROR: Could not find a version that satisfies the requirement numba>=0.53 (from resampy) (from versions: none)
       > ERROR: No matching distribution found for numba>=0.53
       >
       For full logs, run 'nix log /nix/store/7wr9np619iylylww86mcv1d2b4qi4siq-python3.10-resampy-0.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/xfi54h9dr88cmd1lpg67fk37zvig83d4-python3.10-librosa-0.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zq3kbfmmy9x3m4jw8rr0a4ghl09fszgd-pitivi-2023.03.drv' failed to build

```
### Additional context

Saw a few packages that relied on some python libraries failing to build in issues. This issue is causing pitivi to not be able to build, as well.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.4.8, NixOS, 23.11 (Tapir), 23.11.20230808.41c7605`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248363
