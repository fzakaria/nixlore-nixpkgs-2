From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: does not build with `withPython = true`
Date: Mon, 12 Dec 2022 09:28:46 +0000
Message-ID: <205742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205742
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is no longer possible to build GIMP with `withPython` set to `true` (an argument added in #203395), due to `pathlib2` being broken by `scandir` being removed in #205329. Python 2 support in GIMP is still needed for at least one plugin (`gimpPlugins.resynthesizer`) to work correctly.

Is this something possible to fix with the direction nixpkgs is going with in the near future for Python 2, or should we expect GIMP with Python 2 to no longer be supported whatsoever in nixpkgs?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build GIMP with `withPython = true`, e.g. `nix-build --expr '(import path/to/nixpkgs {}).gimp.override { withPython = true; }'`.

### Build log
Resulting logs
```
building '/nix/store/p2g6ncmzyll3fwmcsznzd1gk0prx5q46-python2.7-pathlib2-2.3.7.post1.drv'...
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
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/3h6xvydd441pahjg3nsi2xli39i5mqws-pathlib2-2.3.7.post1.tar.gz
source root is pathlib2-2.3.7.post1
setting SOURCE_DATE_EPOCH to timestamp 1644515165 of file pathlib2-2.3.7.post1/setup.cfg
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
/nix/store/9hj20pin10ikd9lx9m13jqyx7808w5q1-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/dist.py:476: UserWarning: Normalizing '2.3.7-post1' to '2.3.7.post1'
  normalized_version,
running bdist_wheel
The [wheel] section is deprecated. Use [bdist_wheel] instead.
running build
running build_py
creating build
creating build/lib
creating build/lib/pathlib2
copying pathlib2/__init__.py -> build/lib/pathlib2
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/pathlib2
copying build/lib/pathlib2/__init__.py -> build/bdist.linux-x86_64/wheel/pathlib2
running install_egg_info
running egg_info
writing requirements to pathlib2.egg-info/requires.txt
writing pathlib2.egg-info/PKG-INFO
writing top-level names to pathlib2.egg-info/top_level.txt
writing dependency_links to pathlib2.egg-info/dependency_links.txt
reading manifest file 'pathlib2.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files found matching 'codecov.yml'
warning: no previously-included files found matching '.pre-commit-config.yaml'
no previously-included directories found matching 'appveyor'
writing manifest file 'pathlib2.egg-info/SOURCES.txt'
Copying pathlib2.egg-info to build/bdist.linux-x86_64/wheel/pathlib2-2.3.7.post1-py2.7.egg-info
running install_scripts
adding license file "LICENSE.rst" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/pathlib2-2.3.7.post1.dist-info/WHEEL
creating 'dist/pathlib2-2.3.7.post1-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pathlib2/__init__.py'
adding 'pathlib2-2.3.7.post1.dist-info/LICENSE.rst'
adding 'pathlib2-2.3.7.post1.dist-info/METADATA'
adding 'pathlib2-2.3.7.post1.dist-info/WHEEL'
adding 'pathlib2-2.3.7.post1.dist-info/top_level.txt'
adding 'pathlib2-2.3.7.post1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/pathlib2-2.3.7.post1/dist /build/pathlib2-2.3.7.post1
DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support pip 21.0 will remove support for this functionality.
Processing ./pathlib2-2.3.7.post1-py2.py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement scandir; python_version < "3.5" (from pathlib2==2.3.7.post1) (from versions: none)
ERROR: No matching distribution found for scandir; python_version < "3.5" (from pathlib2==2.3.7.post1)
error: builder for '/nix/store/p2g6ncmzyll3fwmcsznzd1gk0prx5q46-python2.7-pathlib2-2.3.7.post1.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'pathlib2-2.3.7.post1.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/pathlib2-2.3.7.post1/dist /build/pathlib2-2.3.7.post1
       > DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support pip 21.0 will remove support for this functionality.
       > Processing ./pathlib2-2.3.7.post1-py2.py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement scandir; python_version < "3.5" (from pathlib2==2.3.7.post1) (from versions: none)
       > ERROR: No matching distribution found for scandir; python_version < "3.5" (from pathlib2==2.3.7.post1)
       For full logs, run 'nix log /nix/store/p2g6ncmzyll3fwmcsznzd1gk0prx5q46-python2.7-pathlib2-2.3.7.post1.drv'.
error: 1 dependencies of derivation '/nix/store/shd4vr50bmhly1viqbriml60pc9wdnkm-python2.7-pytest-4.6.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7mh9ab32w5ppjcj545dx20nbkndk08r7-python2.7-pycairo-1.18.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mnabc4xqr61qkn6135gky7s2lbzkfdql-python-2.7.18.5-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/akb775905kjzrw09cyc9x8mn11iqfyx9-gimp-2.10.32.drv' failed to build
```
### Additional context
A brief history, or at least the parts I know about:
1. Python 2 support no longer added by default in GIMP, instead conditioned under `withPython`, in #203395.
2. `gimp.override { withPython = true; }` still built correctly after this.
3. Some packages were removed in #205329, after which `pathlib2` and hence `gimp.override { withPython = true; }` no longer build.

### Notify maintainers

@jtojnar (maintainer for `gimp`)
@fabianhjr (#203395)
@dotlambda (#205329)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 23.05 (Stoat), 23.05.20221211.64e0bf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/yq25kfsb7visb44srd694z5rwmpcb05k-source`
```
(Build was run on nixpkgs master commit 1499ad5337c274eb7b15e7cbc67d947507c01d65.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205742
