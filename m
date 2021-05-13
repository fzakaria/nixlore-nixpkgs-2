From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-databases does not build
Date: Thu, 13 May 2021 12:58:03 +0000
Message-ID: <122827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122827
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-shell -p "python3.withPackages(ps: [ ps.databases ])"` leads to a failure.
```
% nix-shell -p "python3.withPackages(ps: [ ps.databases ])"                                                                                         :(
these derivations will be built:
  /nix/store/d10yppqpz0nd76wpnnjf014f1jinw3v1-python3.8-databases-0.2.6.drv
  /nix/store/sq34dgylppgai5s97lsn3bqd51ikf1gk-python3-3.8.9-env.drv
building '/nix/store/d10yppqpz0nd76wpnnjf014f1jinw3v1-python3.8-databases-0.2.6.drv'...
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
unpacking sources
unpacking source archive /nix/store/kblr34flqmx8kmib6v8j8jhbknxk8hpg-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_integration.py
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
creating build/lib/databases
copying databases/__init__.py -> build/lib/databases
copying databases/core.py -> build/lib/databases
copying databases/importer.py -> build/lib/databases
copying databases/interfaces.py -> build/lib/databases
creating build/lib/databases/backends
copying databases/backends/__init__.py -> build/lib/databases/backends
copying databases/backends/mysql.py -> build/lib/databases/backends
copying databases/backends/postgres.py -> build/lib/databases/backends
copying databases/backends/sqlite.py -> build/lib/databases/backends
copying databases/py.typed -> build/lib/databases
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/databases
copying build/lib/databases/__init__.py -> build/bdist.linux-x86_64/wheel/databases
copying build/lib/databases/core.py -> build/bdist.linux-x86_64/wheel/databases
copying build/lib/databases/importer.py -> build/bdist.linux-x86_64/wheel/databases
copying build/lib/databases/interfaces.py -> build/bdist.linux-x86_64/wheel/databases
creating build/bdist.linux-x86_64/wheel/databases/backends
copying build/lib/databases/backends/__init__.py -> build/bdist.linux-x86_64/wheel/databases/backends
copying build/lib/databases/backends/mysql.py -> build/bdist.linux-x86_64/wheel/databases/backends
copying build/lib/databases/backends/postgres.py -> build/bdist.linux-x86_64/wheel/databases/backends
copying build/lib/databases/backends/sqlite.py -> build/bdist.linux-x86_64/wheel/databases/backends
copying build/lib/databases/py.typed -> build/bdist.linux-x86_64/wheel/databases
running install_data
creating build/bdist.linux-x86_64/wheel/databases-0.2.6.data
creating build/bdist.linux-x86_64/wheel/databases-0.2.6.data/data
copying LICENSE.md -> build/bdist.linux-x86_64/wheel/databases-0.2.6.data/data/
running install_egg_info
running egg_info
creating databases.egg-info
writing databases.egg-info/PKG-INFO
writing dependency_links to databases.egg-info/dependency_links.txt
writing requirements to databases.egg-info/requires.txt
writing top-level names to databases.egg-info/top_level.txt
writing manifest file 'databases.egg-info/SOURCES.txt'
reading manifest file 'databases.egg-info/SOURCES.txt'
writing manifest file 'databases.egg-info/SOURCES.txt'
Copying databases.egg-info to build/bdist.linux-x86_64/wheel/databases-0.2.6-py3.8.egg-info
running install_scripts
adding license file "LICENSE.md" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/databases-0.2.6.dist-info/WHEEL
creating 'dist/databases-0.2.6-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'databases/__init__.py'
adding 'databases/core.py'
adding 'databases/importer.py'
adding 'databases/interfaces.py'
adding 'databases/py.typed'
adding 'databases/backends/__init__.py'
adding 'databases/backends/mysql.py'
adding 'databases/backends/postgres.py'
adding 'databases/backends/sqlite.py'
adding 'databases-0.2.6.data/data/LICENSE.md'
adding 'databases-0.2.6.dist-info/LICENSE.md'
adding 'databases-0.2.6.dist-info/METADATA'
adding 'databases-0.2.6.dist-info/WHEEL'
adding 'databases-0.2.6.dist-info/top_level.txt'
adding 'databases-0.2.6.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./databases-0.2.6-py3-none-any.whl
Requirement already satisfied: sqlalchemy in /nix/store/cxczg0zmyyhqp40n2j6blsi32gn4n2gx-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages (from databases==0.2.6) (1.3.23)
Installing collected packages: databases
Successfully installed databases-0.2.6
/build/source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kcig4ag7icxb0pcgyg3ha4x1s9s4634l-python3.8-databases-0.2.6
strip is /nix/store/5xyjd2qiily84lcv2w2grmwsb8r1hqpr-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kcig4ag7icxb0pcgyg3ha4x1s9s4634l-python3.8-databases-0.2.6/lib
patching script interpreter paths in /nix/store/kcig4ag7icxb0pcgyg3ha4x1s9s4634l-python3.8-databases-0.2.6
checking for references to /build/ in /nix/store/kcig4ag7icxb0pcgyg3ha4x1s9s4634l-python3.8-databases-0.2.6...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
============================= test session starts ==============================
platform linux -- Python 3.8.9, pytest-6.2.3, py-1.10.0, pluggy-0.13.1
rootdir: /build/source
collected 9 items / 1 error / 8 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/test_connection_options.py _______________
ImportError while importing test module '/build/source/tests/test_connection_options.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_connection_options.py:5: in <module>
    from databases.backends.mysql import MySQLBackend
/nix/store/kcig4ag7icxb0pcgyg3ha4x1s9s4634l-python3.8-databases-0.2.6/lib/python3.8/site-packages/databases/backends/mysql.py:6: in <module>
    import aiomysql
/nix/store/mfds7xfgl0n3fnbk4l9z4g26qc2laif8-python3.8-aiomysql-0.0.21/lib/python3.8/site-packages/aiomysql/__init__.py:32: in <module>
    from .connection import Connection, connect
/nix/store/mfds7xfgl0n3fnbk4l9z4g26qc2laif8-python3.8-aiomysql-0.0.21/lib/python3.8/site-packages/aiomysql/connection.py:19: in <module>
    from pymysql.util import byte2int, int2byte
E   ModuleNotFoundError: No module named 'pymysql.util'
=========================== short test summary info ============================
ERROR tests/test_connection_options.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.40s ===============================
builder for '/nix/store/d10yppqpz0nd76wpnnjf014f1jinw3v1-python3.8-databases-0.2.6.drv' failed with exit code 2
cannot build derivation '/nix/store/sq34dgylppgai5s97lsn3bqd51ikf1gk-python3-3.8.9-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sq34dgylppgai5s97lsn3bqd51ikf1gk-python3-3.8.9-env.drv' failed
```
**Notify maintainers**

@costrouc , affects starlette (@wd15 )

**Metadata**

% nix-shell -p nix-info --run "nix-info -m"                                                                                                         :(
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rcw3a87m7jycgr6hfbg6zrnr3fj6wg20-nix-info
copying path '/nix/store/rcw3a87m7jycgr6hfbg6zrnr3fj6wg20-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-4-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(holger): `"home-manager, nixpkgs-21.05pre287374.1c16013bd6e"`
 - nixpkgs: `/home/holger/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122827
