From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Tue, 29 Mar 2022 10:35:47 +0000
Message-ID: <165226.rc837321988@nixpkgs.nixlore.dev>
In-Reply-To: <165226.rc835773809@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.rc835773809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r837321988
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -2,39 +2,51 @@
> [...]
> +  jarHash = "sha256-UGiEoTZ17IhLG72FZ18Zb+Ej4T8z9rMIMDUxzSZGZyY=";
> +  skeinJar = callPackage ./skeinjar.nix { inherit pname version jarHash; };
> +
>    disabled = isPy27;
>  
> -  propagatedBuildInputs = with pythonPackages; [ cryptography grpcio grpcio-tools jupyter pytest pyyaml requests jre ];
> +  propagatedBuildInputs = [ cryptography grpcio pyyaml ];
> +  buildInputs = [ pytest jupyter grpcio-tools ];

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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/b2wmn6dcz4v5qmcy65n82l7wy378qbxy-skein-0.8.1.tar.gz
source root is skein-0.8.1
setting SOURCE_DATE_EPOCH to timestamp 1614705207 of file skein-0.8.1/skein/_version.py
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
running build_proto
running build_py
creating build
creating build/lib
creating build/lib/skein
copying skein/objects.py -> build/lib/skein
copying skein/exceptions.py -> build/lib/skein
copying skein/model.py -> build/lib/skein
copying skein/cli.py -> build/lib/skein
copying skein/core.py -> build/lib/skein
copying skein/__init__.py -> build/lib/skein
copying skein/tornado.py -> build/lib/skein
copying skein/kv.py -> build/lib/skein
copying skein/utils.py -> build/lib/skein
copying skein/_version.py -> build/lib/skein
copying skein/ui.py -> build/lib/skein
creating build/lib/skein/proto
copying skein/proto/__init__.py -> build/lib/skein/proto
copying skein/proto/skein_pb2_grpc.py -> build/lib/skein/proto
copying skein/proto/skein_pb2.py -> build/lib/skein/proto
creating build/lib/skein/recipes
copying skein/recipes/ipython_kernel.py -> build/lib/skein/recipes
copying skein/recipes/__init__.py -> build/lib/skein/recipes
copying skein/recipes/jupyter_notebook.py -> build/lib/skein/recipes
creating build/lib/skein/java
copying skein/java/skein.jar -> build/lib/skein/java
UPDATING build/lib/skein/_version.py
set build/lib/skein/_version.py to '0.8.1'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/objects.py -> build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/core.py -> build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/kv.py -> build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/cli.py -> build/bdist.linux-x86_64/wheel/skein
creating build/bdist.linux-x86_64/wheel/skein/java
copying build/lib/skein/java/skein.jar -> build/bdist.linux-x86_64/wheel/skein/java
creating build/bdist.linux-x86_64/wheel/skein/proto
copying build/lib/skein/proto/skein_pb2_grpc.py -> build/bdist.linux-x86_64/wheel/skein/proto
copying build/lib/skein/proto/skein_pb2.py -> build/bdist.linux-x86_64/wheel/skein/proto
copying build/lib/skein/proto/__init__.py -> build/bdist.linux-x86_64/wheel/skein/proto
copying build/lib/skein/model.py -> build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/ui.py -> build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/tornado.py -> build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/utils.py -> build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/__init__.py -> build/bdist.linux-x86_64/wheel/skein
creating build/bdist.linux-x86_64/wheel/skein/recipes
copying build/lib/skein/recipes/__init__.py -> build/bdist.linux-x86_64/wheel/skein/recipes
copying build/lib/skein/recipes/jupyter_notebook.py -> build/bdist.linux-x86_64/wheel/skein/recipes
copying build/lib/skein/recipes/ipython_kernel.py -> build/bdist.linux-x86_64/wheel/skein/recipes
copying build/lib/skein/_version.py -> build/bdist.linux-x86_64/wheel/skein
copying build/lib/skein/exceptions.py -> build/bdist.linux-x86_64/wheel/skein
running install_egg_info
running egg_info
writing skein.egg-info/PKG-INFO
writing dependency_links to skein.egg-info/dependency_links.txt
writing entry points to skein.egg-info/entry_points.txt
writing requirements to skein.egg-info/requires.txt
writing top-level names to skein.egg-info/top_level.txt
reading manifest file 'skein.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'java/target'
warning: no previously-included files found matching 'java/dependency-reduced-pom.xml'
adding license file 'LICENSE'
writing manifest file 'skein.egg-info/SOURCES.txt'
Copying skein.egg-info to build/bdist.linux-x86_64/wheel/skein-0.8.1-py3.9.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/skein-0.8.1.dist-info/WHEEL
creating 'dist/skein-0.8.1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'skein/__init__.py'
adding 'skein/_version.py'
adding 'skein/cli.py'
adding 'skein/core.py'
adding 'skein/exceptions.py'
adding 'skein/kv.py'
adding 'skein/model.py'
adding 'skein/objects.py'
adding 'skein/tornado.py'
adding 'skein/ui.py'
adding 'skein/utils.py'
adding 'skein/java/skein.jar'
adding 'skein/proto/__init__.py'
adding 'skein/proto/skein_pb2.py'
adding 'skein/proto/skein_pb2_grpc.py'
adding 'skein/recipes/__init__.py'
adding 'skein/recipes/ipython_kernel.py'
adding 'skein/recipes/jupyter_notebook.py'
adding 'skein-0.8.1.dist-info/LICENSE'
adding 'skein-0.8.1.dist-info/METADATA'
adding 'skein-0.8.1.dist-info/WHEEL'
adding 'skein-0.8.1.dist-info/entry_points.txt'
adding 'skein-0.8.1.dist-info/top_level.txt'
adding 'skein-0.8.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/skein-0.8.1/dist /build/skein-0.8.1
Processing ./skein-0.8.1-py3-none-any.whl
Requirement already satisfied: cryptography in /nix/store/1ak7jkgjyyqxwy13cm2qzfvdyy8d47nc-python3.9-cryptography-36.0.0/lib/python3.9/site-packages (from skein==0.8.1) (36.0.0)
Requirement already satisfied: pyyaml in /nix/store/va4j4930kj0svadrq01pvv83k3rvbl59-python3.9-pyyaml-6.0/lib/python3.9/site-packages (from skein==0.8.1) (6.0)
Requirement already satisfied: protobuf>=3.5.0 in /nix/store/w51jrjasqy1dh71bvwcd4jdaf7yy63wk-python3.9-protobuf-3.19.3/lib/python3.9/site-packages (from skein==0.8.1) (3.19.3)
Requirement already satisfied: grpcio>=1.11.0 in /nix/store/682808rzfh3lkvhl48ppm9kx2z7hy00c-python3.9-grpcio-1.43.0/lib/python3.9/site-packages (from skein==0.8.1) (1.43.0)
Requirement already satisfied: six>=1.5.2 in /nix/store/5cqp0x613vxqlad25w18fmzcyi0p7lzv-python3.9-six-1.16.0/lib/python3.9/site-packages (from grpcio>=1.11.0->skein==0.8.1) (1.16.0)
Requirement already satisfied: cffi>=1.12 in /nix/store/8nhm05fvzscamaqmcpqfkqna6lwdb4m1-python3.9-cffi-1.15.0/lib/python3.9/site-packages (from cryptography->skein==0.8.1) (1.15.0)
Requirement already satisfied: pycparser in /nix/store/ykg29kij732bj9vic5vsw993s9wq1686-python3.9-pycparser-2.21/lib/python3.9/site-packages (from cffi>=1.12->cryptography->skein==0.8.1) (2.21)
Installing collected packages: skein
Successfully installed skein-0.8.1
/build/skein-0.8.1
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8vy26qphxs09p0626zanspnn0n33rq9p-python3.9-skein-0.8.1
strip is /nix/store/jz10kjr0lnhynwxnrzv4kcwbjs5s0ri8-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/8vy26qphxs09p0626zanspnn0n33rq9p-python3.9-skein-0.8.1/lib  /nix/store/8vy26qphxs09p0626zanspnn0n33rq9p-python3.9-skein-0.8.1/bin 
patching script interpreter paths in /nix/store/8vy26qphxs09p0626zanspnn0n33rq9p-python3.9-skein-0.8.1
checking for references to /build/ in /nix/store/8vy26qphxs09p0626zanspnn0n33rq9p-python3.9-skein-0.8.1...
Rewriting #!/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/bin/python3.9 to #!/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10
wrapping `/nix/store/8vy26qphxs09p0626zanspnn0n33rq9p-python3.9-skein-0.8.1/bin/skein'...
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
Check whether the following modules can be imported: skein
@nix { "action": "setPhase", "phase": "setuptoolsCheckPhase" }
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing skein.egg-info/PKG-INFO
writing dependency_links to skein.egg-info/dependency_links.txt
writing entry points to skein.egg-info/entry_points.txt
writing requirements to skein.egg-info/requires.txt
writing top-level names to skein.egg-info/top_level.txt
reading manifest file 'skein.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'java/target'
warning: no previously-included files found matching 'java/dependency-reduced-pom.xml'
adding license file 'LICENSE'
writing manifest file 'skein.egg-info/SOURCES.txt'
running build_ext
test_kv (unittest.loader._FailedTest) ... ERROR
test_model (unittest.loader._FailedTest) ... ERROR
test_ui (unittest.loader._FailedTest) ... ERROR
test_tornado (unittest.loader._FailedTest) ... ERROR
test_cli (unittest.loader._FailedTest) ... ERROR
test_core (unittest.loader._FailedTest) ... ERROR
conftest (unittest.loader._FailedTest) ... ERROR
skein.test.test_cli (unittest.loader._FailedTest) ... ERROR
skein.test.test_core (unittest.loader._FailedTest) ... ERROR
skein.test.test_kv (unittest.loader._FailedTest) ... ERROR
skein.test.test_model (unittest.loader._FailedTest) ... ERROR
skein.test.test_tornado (unittest.loader._FailedTest) ... ERROR
skein.test.test_ui (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: test_kv (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_kv
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/skein-0.8.1/skein/test/test_kv.py", line 10, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: test_model (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_model
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/skein-0.8.1/skein/test/test_model.py", line 7, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: test_ui (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_ui
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/skein-0.8.1/skein/test/test_ui.py", line 1, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: test_tornado (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_tornado
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/skein-0.8.1/skein/test/test_tornado.py", line 4, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: test_cli (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_cli
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/skein-0.8.1/skein/test/test_cli.py", line 9, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: test_core (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_core
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/skein-0.8.1/skein/test/test_core.py", line 11, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: conftest (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: conftest
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/skein-0.8.1/skein/test/conftest.py", line 6, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: skein.test.test_cli (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: skein.test.test_cli
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/skein-0.8.1/skein/test/test_cli.py", line 9, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: skein.test.test_core (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: skein.test.test_core
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/skein-0.8.1/skein/test/test_core.py", line 11, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: skein.test.test_kv (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: skein.test.test_kv
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/skein-0.8.1/skein/test/test_kv.py", line 10, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: skein.test.test_model (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: skein.test.test_model
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/skein-0.8.1/skein/test/test_model.py", line 7, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: skein.test.test_tornado (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: skein.test.test_tornado
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/skein-0.8.1/skein/test/test_tornado.py", line 4, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


======================================================================
ERROR: skein.test.test_ui (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: skein.test.test_ui
Traceback (most recent call last):
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/skein-0.8.1/skein/test/test_ui.py", line 1, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'


----------------------------------------------------------------------
Ran 13 tests in 0.001s

FAILED (errors=13)
Test failed: <unittest.runner.TextTestResult run=13 errors=13 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=13 errors=13 failures=0>

```
