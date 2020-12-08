From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tldextract 3.1.0: No matching distribution found for filelock>=3.0.8
Date: Tue, 08 Dec 2020 21:53:02 +0000
Message-ID: <106388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106388
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Python 3 package `tldextract` fails to build with the error: No matching distribution found for filelock>=3.0.8

**To Reproduce**
Steps to reproduce the behavior:
1. `cd nixpkgs`
2. `nix build -f default.nix python3Packages.tldextract`

**Expected behavior**
I expected the package to build.

**Screenshots**
```
building '/nix/store/ll81p556xgp772h9rcsxrk5lr6r3fcyp-python3.8-tldextract-3.1.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/b4k88761jjrsg6kmks2hw81p3zb9qpj0-tldextract-3.1.0.tar.gz
source root is tldextract-3.1.0
setting SOURCE_DATE_EPOCH to timestamp 1606077529 of file tldextract-3.1.0/tldextract/_version.py
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/tldextract
copying tldextract/__init__.py -> build/lib/tldextract
copying tldextract/__main__.py -> build/lib/tldextract
copying tldextract/_version.py -> build/lib/tldextract
copying tldextract/cache.py -> build/lib/tldextract
copying tldextract/cli.py -> build/lib/tldextract
copying tldextract/remote.py -> build/lib/tldextract
copying tldextract/suffix_list.py -> build/lib/tldextract
copying tldextract/tldextract.py -> build/lib/tldextract
running egg_info
writing tldextract.egg-info/PKG-INFO
writing dependency_links to tldextract.egg-info/dependency_links.txt
writing entry points to tldextract.egg-info/entry_points.txt
writing requirements to tldextract.egg-info/requires.txt
writing top-level names to tldextract.egg-info/top_level.txt
reading manifest file 'tldextract.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'tldextract.egg-info/SOURCES.txt'
copying tldextract/.tld_set_snapshot -> build/lib/tldextract
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/__init__.py -> build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/__main__.py -> build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/_version.py -> build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/cache.py -> build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/cli.py -> build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/remote.py -> build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/suffix_list.py -> build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/tldextract.py -> build/bdist.linux-x86_64/wheel/tldextract
copying build/lib/tldextract/.tld_set_snapshot -> build/bdist.linux-x86_64/wheel/tldextract
running install_egg_info
Copying tldextract.egg-info to build/bdist.linux-x86_64/wheel/tldextract-3.1.0-py3.8.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/tldextract-3.1.0.dist-info/WHEEL
creating 'dist/tldextract-3.1.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'tldextract/.tld_set_snapshot'
adding 'tldextract/__init__.py'
adding 'tldextract/__main__.py'
adding 'tldextract/_version.py'
adding 'tldextract/cache.py'
adding 'tldextract/cli.py'
adding 'tldextract/remote.py'
adding 'tldextract/suffix_list.py'
adding 'tldextract/tldextract.py'
adding 'tldextract-3.1.0.dist-info/LICENSE'
adding 'tldextract-3.1.0.dist-info/METADATA'
adding 'tldextract-3.1.0.dist-info/WHEEL'
adding 'tldextract-3.1.0.dist-info/entry_points.txt'
adding 'tldextract-3.1.0.dist-info/top_level.txt'
adding 'tldextract-3.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/tldextract-3.1.0/dist /build/tldextract-3.1.0
Processing ./tldextract-3.1.0-py2.py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement filelock>=3.0.8 (from tldextract)
ERROR: No matching distribution found for filelock>=3.0.8
builder for '/nix/store/ll81p556xgp772h9rcsxrk5lr6r3fcyp-python3.8-tldextract-3.1.0.drv' failed with exit code 1
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03.git.5b7667a1c5e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - nixpkgs: `/home/emmanuel/projects/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:

  - python3Packages.tldextract

# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106388
