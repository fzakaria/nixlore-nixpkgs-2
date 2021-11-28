From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 28 Nov 2021 23:29:25 +0000
Message-ID: <146765.c981173754@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-981173754
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to build and work with Python 3.8 that’s bundled with Xcode as well as Python 3.9 from Nix, but it crashes during the tests using Python 3.8 from Nix. Here’s the build log.
```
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/xvrxy3226g5ymq2yr783q1zlmgf4l7ii-frozendict-2.1.1.tar.gz
source root is frozendict-2.1.1
setting SOURCE_DATE_EPOCH to timestamp 1638139457 of file frozendict-2.1.1/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib.macosx-10.6-x86_64-3.8
creating build/lib.macosx-10.6-x86_64-3.8/frozendict
copying frozendict/__init__.py -> build/lib.macosx-10.6-x86_64-3.8/frozendict
copying frozendict/core.py -> build/lib.macosx-10.6-x86_64-3.8/frozendict
copying frozendict/VERSION -> build/lib.macosx-10.6-x86_64-3.8/frozendict
running build_ext
building 'frozendict._frozendict' extension
creating build/temp.macosx-10.6-x86_64-3.8
creating build/temp.macosx-10.6-x86_64-3.8/private
creating build/temp.macosx-10.6-x86_64-3.8/private/tmp
creating build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0
creating build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1
creating build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict
creating build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src
creating build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8
creating build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src
creating build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/Include -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Include -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Include/internal -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects/stringlib -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects/clinic -I/nix/store/5rpfiqanhg1gi1a8k4qq69mxbhz3nxnq-python3-3.8.12/include/python3.8 -c /private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/frozendictobject.c -o build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/frozendictobject.o -DPY_SSIZE_T_CLEAN -DPy_BUILD_CORE
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument][0m
[1m/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/frozendictobject.c:2421:20: [0m[0;1;35mwarning: [0m[1mincompatible pointer to integer conversion returning 'void *' from a function with result type 'Py_hash_t' (aka 'long') [-Wint-conversion][0m
            return NULL;
[0;1;32m                   ^~~~
[0m[1m/nix/store/gsfxxazc51sx6vjdrz6cq8s19x7h5mwh-clang-wrapper-7.1.0/resource-root/include/stddef.h:105:16: [0m[0;1;30mnote: [0mexpanded from macro 'NULL'[0m
#  define NULL ((void*)0)
[0;1;32m               ^~~~~~~~~~
[0m[1m/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/frozendictobject.c:297:1: [0m[0;1;35mwarning: [0m[1munused function 'dictkeys_incref' [-Wunused-function][0m
dictkeys_incref(PyDictKeysObject *dk)
[0;1;32m^
[0m2 warnings generated.
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/Include -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Include -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Include/internal -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects/stringlib -I/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects/clinic -I/nix/store/5rpfiqanhg1gi1a8k4qq69mxbhz3nxnq-python3-3.8.12/include/python3.8 -c /private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects/dictobject.c -o build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects/dictobject.o -DPY_SSIZE_T_CLEAN -DPy_BUILD_CORE
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument][0m
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.36.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-453.19/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.36.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-453.19/lib build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/frozendictobject.o build/temp.macosx-10.6-x86_64-3.8/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/frozendict/src/3_8/cpython_src/Objects/dictobject.o -L/nix/store/5rpfiqanhg1gi1a8k4qq69mxbhz3nxnq-python3-3.8.12/lib -o build/lib.macosx-10.6-x86_64-3.8/frozendict/_frozendict.cpython-38-darwin.so
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.36.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-453.19/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.36.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-453.19/lib'
installing to build/bdist.macosx-10.6-x86_64/wheel
running install
running install_lib
creating build/bdist.macosx-10.6-x86_64
creating build/bdist.macosx-10.6-x86_64/wheel
creating build/bdist.macosx-10.6-x86_64/wheel/frozendict
copying build/lib.macosx-10.6-x86_64-3.8/frozendict/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/frozendict
copying build/lib.macosx-10.6-x86_64-3.8/frozendict/core.py -> build/bdist.macosx-10.6-x86_64/wheel/frozendict
copying build/lib.macosx-10.6-x86_64-3.8/frozendict/VERSION -> build/bdist.macosx-10.6-x86_64/wheel/frozendict
copying build/lib.macosx-10.6-x86_64-3.8/frozendict/_frozendict.cpython-38-darwin.so -> build/bdist.macosx-10.6-x86_64/wheel/frozendict
running install_egg_info
running egg_info
writing frozendict.egg-info/PKG-INFO
writing dependency_links to frozendict.egg-info/dependency_links.txt
writing top-level names to frozendict.egg-info/top_level.txt
reading manifest file 'frozendict.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.txt'
writing manifest file 'frozendict.egg-info/SOURCES.txt'
Copying frozendict.egg-info to build/bdist.macosx-10.6-x86_64/wheel/frozendict-2.1.1-py3.8.egg-info
running install_scripts
adding license file "LICENSE.txt" (matched pattern "LICEN[CS]E*")
creating build/bdist.macosx-10.6-x86_64/wheel/frozendict-2.1.1.dist-info/WHEEL
creating 'dist/frozendict-2.1.1-cp38-cp38-macosx_10_12_x86_64.whl' and adding 'build/bdist.macosx-10.6-x86_64/wheel' to it
adding 'frozendict/VERSION'
adding 'frozendict/__init__.py'
adding 'frozendict/_frozendict.cpython-38-darwin.so'
adding 'frozendict/core.py'
adding 'frozendict-2.1.1.dist-info/LICENSE.txt'
adding 'frozendict-2.1.1.dist-info/METADATA'
adding 'frozendict-2.1.1.dist-info/WHEEL'
adding 'frozendict-2.1.1.dist-info/top_level.txt'
adding 'frozendict-2.1.1.dist-info/RECORD'
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/dist /private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1
Processing ./frozendict-2.1.1-cp38-cp38-macosx_10_12_x86_64.whl
Installing collected packages: frozendict
Successfully installed frozendict-2.1.1
/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/bx4prwlqjf856w4swv6vdz7v9avhwixy-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nd0b93y9rxxj5b4pbm09bvyyhr2ivj61-python3.8-frozendict-2.1.1/lib 
patching script interpreter paths in /nix/store/nd0b93y9rxxj5b4pbm09bvyyhr2ivj61-python3.8-frozendict-2.1.1
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: frozendict
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.8.12, pytest-6.2.5, py-1.10.0, pluggy-1.0.0
rootdir: /private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1
[1mcollecting ... [0m[1m
collected 209 items / 4 deselected / 205 selected                              [0m

test/test_frozendict.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 23%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                                                     [ 25%][0m
test/test_frozendict_c.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 47%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                                                  [ 51%][0m
test/test_frozendict_c_subclass.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0mFatal Python error: Segmentation fault

Current thread 0x0000000204d61600 (most recent call first):
  File "/private/tmp/nix-build-python3.8-frozendict-2.1.1.drv-0/frozendict-2.1.1/test/test_frozendict_c_subclass.py", line 6 in __new__
  File "<string>", line 138 in test_pickle
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/python.py", line 183 in pytest_pyfunc_call
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/python.py", line 1641 in runtest
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 162 in pytest_runtest_call
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 255 in <lambda>
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 311 in from_call
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 254 in call_runtest_hook
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 215 in call_and_report
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 126 in runtestprotocol
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 109 in pytest_runtest_protocol
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/main.py", line 348 in pytest_runtestloop
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/main.py", line 323 in _main
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/main.py", line 269 in wrap_session
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/main.py", line 316 in pytest_cmdline_main
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/1216wh5zl0aihlllllfsf49p6wvr5wzk-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/config/__init__.py", line 162 in main
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/config/__init__.py", line 185 in console_main
  File "/nix/store/jgx91xjidlp66bjhj7r97sg47sipr3p0-python3.8-pytest-6.2.5/lib/python3.8/site-packages/pytest/__main__.py", line 5 in <module>
  File "/nix/store/5rpfiqanhg1gi1a8k4qq69mxbhz3nxnq-python3-3.8.12/lib/python3.8/runpy.py", line 87 in _run_code
  File "/nix/store/5rpfiqanhg1gi1a8k4qq69mxbhz3nxnq-python3-3.8.12/lib/python3.8/runpy.py", line 194 in _run_module_as_main
/nix/store/p29idq7mnl2wnq144bdg8k7cqg8ygg4i-pytest-check-hook/nix-support/setup-hook: line 53: 45522 Segmentation fault: 11  /nix/store/5rpfiqanhg1gi1a8k4qq69mxbhz3nxnq-python3-3.8.12/bin/python3.8 -m pytest -k "not test_union" --ignore="test/test_coold.py" --ignore="test/test_coold_subclass.py"
```
