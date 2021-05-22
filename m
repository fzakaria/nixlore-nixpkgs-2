From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setuptoolsCheckHook: deprecate
Date: Sat, 22 May 2021 10:01:45 +0000
Message-ID: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
In-Reply-To: <124002@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002/commits/64e2365949fee4107a9723af5ea5de6c1b4f017b
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/default.nix           |   1 -
 .../interpreters/python/hooks/default.nix     |  15 +-
 .../python/hooks/pytest-check-hook.sh         |  30 ++--
 .../python/mk-python-derivation.nix           |   4 +-
 .../python-modules/Babel/default.nix          |   5 +
 .../python-modules/aiohttp/default.nix        |   3 +-
 .../async-upnp-client/default.nix             |   3 +-
 .../bootstrapped-pytest/default.nix           | 147 ++++++++++++++++++
 .../python-modules/brotli/default.nix         |  10 +-
 .../python-modules/certifi/default.nix        |   3 +
 .../python-modules/cffi/default.nix           |   5 +
 .../python-modules/construct/default.nix      |   7 +-
 .../python-modules/contextlib2/default.nix    |  10 ++
 .../python-modules/cryptography/default.nix   |   1 +
 .../python-modules/curio/default.nix          |   5 +
 .../python-modules/dateparser/default.nix     |  11 +-
 .../python-modules/decorator/default.nix      |   4 +
 .../python-modules/ecdsa/default.nix          |  13 +-
 .../python-modules/eradicate/default.nix      |   3 +
 .../python-modules/filelock/default.nix       |   4 +
 .../python-modules/flatbuffers/default.nix    |   3 +
 .../python-modules/httplib2/default.nix       |   7 +-
 .../python-modules/hypothesis/2.nix           |  14 +-
 .../python-modules/isort/default.nix          |   3 +
 .../python-modules/itsdangerous/default.nix   |   5 +
 .../python-modules/markdown/default.nix       |   8 +
 .../python-modules/mccabe/default.nix         |   5 +
 .../python-modules/multidict/default.nix      |   4 +
 .../python-modules/nosexcover/default.nix     |   3 +
 pkgs/development/python-modules/pillow/6.nix  |   5 +
 .../python-modules/pillow/default.nix         |   5 +
 .../python-modules/poetry-core/default.nix    |   5 +
 .../python-modules/purl/default.nix           |   8 +
 .../python-modules/pyroma/default.nix         |   7 +
 .../pytest-benchmark/default.nix              |   5 +
 .../python-modules/pytest-forked/default.nix  |   5 +-
 .../python-modules/pytest-mock/default.nix    |   4 +
 .../pytest-subtests/default.nix               |   3 +
 .../python-modules/pytest/default.nix         |  18 ++-
 .../python-modules/python-lz4/default.nix     |   8 +
 .../python-modules/pyyaml/default.nix         |   7 +-
 .../python-modules/requests-mock/default.nix  |  10 ++
 .../python-modules/ruamel_base/default.nix    |   3 +
 .../python-modules/sphinx/default.nix         |   5 +
 .../python-modules/tblib/default.nix          |   6 +-
 .../python-modules/termcolor/default.nix      |   3 +
 .../python-modules/testscenarios/default.nix  |  10 ++
 .../python-modules/trio/default.nix           |  11 +-
 .../python-modules/urllib3/default.nix        |   3 +-
 .../python-modules/urwid/default.nix          |   8 +
 .../python-modules/urwidtrees/default.nix     |   8 +
 .../python-modules/werkzeug/default.nix       |   8 +-
 .../python-modules/yapf/default.nix           |   8 +
 .../python-modules/yarl/default.nix           |  11 +-
 pkgs/top-level/python-packages.nix            |  25 +--
 55 files changed, 451 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/development/python-modules/bootstrapped-pytest/default.nix

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 5f13418aa588..6bd129e862b5 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -58,7 +58,6 @@ with pkgs;
               pythonRemoveBinBytecodeHook
               pythonRemoveTestsDirHook
               setuptoolsBuildHook
-              setuptoolsCheckHook
               venvShellHook
               wheelUnpackHook
 
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 1a64c79232bc..81ac3288910f 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -64,12 +64,14 @@ in rec {
       };
     } ./pip-install-hook.sh) {};
 
-  pytestCheckHook = callPackage ({ pytest }:
+  pytestCheckHook = callPackage ({ bootstrapped-pytest, enforcedPythonPackages ? [] }:
     makeSetupHook {
       name = "pytest-check-hook";
-      deps = [ pytest ];
+      deps = [ ];
       substitutions = {
         inherit pythonCheckInterpreter;
+        prefixPythonPath = lib.concatStringsSep ":" (lib.forEach enforcedPythonPackages (p: "${p}/${python.sitePackages}"));
+        pytest = "${bootstrapped-pytest}/${python.sitePackages}";
       };
     } ./pytest-check-hook.sh) {};
 
@@ -131,15 +133,6 @@ in rec {
       };
     } ./setuptools-build-hook.sh) {};
 
-  setuptoolsCheckHook = callPackage ({ setuptools }:
-    makeSetupHook {
-      name = "setuptools-check-hook";
-      deps = [ setuptools ];
-      substitutions = {
-        inherit pythonCheckInterpreter setuppy;
-      };
-    } ./setuptools-check-hook.sh) {};
-
   venvShellHook = disabledIf (!isPy3k) (callPackage ({ }:
     makeSetupHook {
       name = "venv-shell-hook";
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 0f708f888292..681f6a94f6d7 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -32,7 +32,7 @@ function pytestCheckPhase() {
     runHook preCheck
 
     # Compose arguments
-    args=" -m pytest"
+    args=" -m pytest -n $NIX_BUILD_CORES"
     if [ -n "$disabledTests" ]; then
         disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
       args+=" -k \""$disabledTestsString"\""
@@ -50,25 +50,25 @@ function pytestCheckPhase() {
       args+=" --ignore=\"$path\""
     done
     args+=" ${pytestFlagsArray[@]}"
-    eval "@pythonCheckInterpreter@ $args"
+
+    PYTHONPATH_TMP="@prefixPythonPath@:$PYTHONPATH:@pytest@"
+
+    PYTHONPATH=$PYTHONPATH_TMP eval "@pythonCheckInterpreter@ $args"
 
     runHook postCheck
     echo "Finished executing pytestCheckPhase"
 }
 
-if [ -z "${dontUsePytestCheck-}" ] && [ -z "${installCheckPhase-}" ]; then
-    echo "Using pytestCheckPhase"
-    preDistPhases+=" pytestCheckPhase"
+# because pytestCheckHook has replaced setuptoolsCheckHook,
+# the hook must still be executed even if dontUsePytestCheck is set,
+# as long as dontUseSetuptoolsCheck is not set
+if [ -z "${dontUsePytestCheck-}" ] && [ -z "${installCheckPhase-}" ] \
+    || ( [ -n "${dontUsePytestCheck-}" ] && [ -z "${dontUseSetuptoolsCheck-}" ] ); then
 
-    # It's almost always the case that setuptoolsCheckPhase should not be ran
-    # when the pytestCheckHook is being ran
-    if [ -z "${useSetuptoolsCheck-}" ]; then
-        dontUseSetuptoolsCheck=1
-
-        # Remove command if already injected into preDistPhases
-        if [[ "$preDistPhases" =~ "setuptoolsCheckPhase" ]]; then
-            echo "Removing setuptoolsCheckPhase"
-            preDistPhases=${preDistPhases/setuptoolsCheckPhase/}
-        fi
+    # prevent the hook from beeing executed more than once
+    # (It is now included by default in all setuptools based python builds)
+    if ! [[ "$preDistPhases" =~ "pytestCheckPhase" ]]; then
+        echo "Using pytestCheckPhase"
+        preDistPhases+=" pytestCheckPhase"
     fi
 fi
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 4917b167046e..6158d199a733 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -14,13 +14,13 @@
 , flitBuildHook
 , pipBuildHook
 , pipInstallHook
+, pytestCheckHook
 , pythonCatchConflictsHook
 , pythonImportsCheckHook
 , pythonNamespacesHook
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
 , setuptoolsBuildHook
-, setuptoolsCheckHook
 , wheelUnpackHook
 , eggUnpackHook
 , eggBuildHook
@@ -162,7 +162,7 @@ let
       # Longer-term we should get rid of this and require
       # users of this function to set the `installCheckPhase` or
       # pass in a hook that sets it.
-      setuptoolsCheckHook
+      pytestCheckHook
     ] ++ checkInputs;
 
     postFixup = lib.optionalString (!dontWrapPythonPrograms) ''
diff --git a/pkgs/development/python-modules/Babel/default.nix b/pkgs/development/python-modules/Babel/default.nix
index 183478396eb7..f466c6827485 100644
--- a/pkgs/development/python-modules/Babel/default.nix
+++ b/pkgs/development/python-modules/Babel/default.nix
@@ -15,6 +15,11 @@ buildPythonPackage rec {
 
   doCheck = !stdenv.isDarwin;
 
+  # Disable parallel tests. multiple tests were crashing
+  pytestFlagsArray = [
+    "-n" "0"
+  ];
+
   meta = with lib; {
     homepage = "http://babel.edgewall.org";
     description = "A collection of tools for internationalizing Python applications";
diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index c0722c8c9781..5d7d759ca899 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -14,6 +14,7 @@
 , brotlipy
 , freezegun
 , gunicorn
+, pytest_6_1
 , pytest-mock
 , pytest-xdist
 , pytestCheckHook
@@ -53,7 +54,7 @@ buildPythonPackage rec {
     gunicorn
     pytest-mock
     pytest-xdist
-    pytestCheckHook
+    (pytestCheckHook.override { enforcedPythonPackages = [ pytest_6_1 ]; })
     re-assert
     trustme
   ];
diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
index cc0e0513ed1f..ad9e99a9880b 100644
--- a/pkgs/development/python-modules/async-upnp-client/default.nix
+++ b/pkgs/development/python-modules/async-upnp-client/default.nix
@@ -4,6 +4,7 @@
 , buildPythonPackage
 , defusedxml
 , fetchFromGitHub
+, pytest_6_1
 , pytest-asyncio
 , pytestCheckHook
 , python-didl-lite
@@ -32,7 +33,7 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    pytestCheckHook
+    (pytestCheckHook.override { enforcedPythonPackages = [ pytest_6_1 ]; })
     pytest-asyncio
   ];
 
diff --git a/pkgs/development/python-modules/bootstrapped-pytest/default.nix b/pkgs/development/python-modules/bootstrapped-pytest/default.nix
new file mode 100644
index 000000000000..7531bff62be1
--- /dev/null
+++ b/pkgs/development/python-modules/bootstrapped-pytest/default.nix
@@ -0,0 +1,147 @@
+# A pytest(-xdist) package that does not depend on any other python packages
+# Can be used to test all other packages without causing infinite recursion
+
+{ bootstrapped-pip
+, fetchPypi
+, isPy27
+, lib
+, makeWrapper
+, python
+, stdenv
+, unzip
+
+# python packages to take sources from
+, apipkg
+, attrs
+, execnet
+, iniconfig
+, packaging
+, pluggy
+, py
+, pyparsing
+, pytest
+, pytest-forked
+, pytest-xdist
+, setuptools-scm
+, setuptools
+, toml
+, python2Packages
+, breakpointHook
+}:
+
+let
+
+  # the order is relevant for renaming unpacked archives
+  allDeps = [
+    apipkg
+    attrs
+    execnet
+    iniconfig
+    packaging
+    pluggy
+    py
+    pyparsing
+    pytest
+    pytest-forked
+    pytest-xdist
+    setuptools-scm
+    setuptools
+    toml
+  ] ++ (lib.optionals isPy27 ( with python2Packages; [
+    atomicwrites
+    configparser
+    contextlib2
+    funcsigs
+    importlib-metadata
+    more-itertools
+    pathlib2
+    scandir
+    six
+    zipp
+  ]));
+
+  extraPnames = lib.optionals isPy27 [
+    "atomicwrites"
+    "configparser"
+    "contextlib2"
+    "funcsigs"
+    "importlib_metadata"
+    "more-itertools"
+    "pathlib2"
+    "scandir"
+    "six"
+    "zipp"
+  ];
+
+in
+
+stdenv.mkDerivation rec {
+
+  pname = "pytest";
+
+  inherit (pytest) version;
+
+  name = "${python.libPrefix}-bootstrapped-${pname}-${version}";
+
+  srcs = lib.forEach allDeps (dep: dep.src);
+
+  allDepNames = lib.forEach allDeps (dep: dep.pname);
+
+  sourceRoot = ".";
+
+  format = "other";
+
+  doCheck = true;
+
+  postPatch = ''
+    mkdir -p $out/bin
+  '';
+
+  nativeBuildInputs = [ bootstrapped-pip makeWrapper unzip  breakpointHook];
+
+  buildInputs = [ python ];
+
+  dontInstall = true;
+
+  buildPhase = lib.strings.optionalString (!stdenv.hostPlatform.isWindows) ''
+    export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
+
+    # Give folders a known name
+    mkdir renamed
+    mv source renamed/pyparsing
+    mv setuptools-* renamed/setuptools
+    mv setuptools_scm* renamed/setuptools_scm
+    for dep in apipkg attrs execnet iniconfig packaging pluggy toml pytest-xdist pytest-forked pytest py ${toString extraPnames}; do
+      echo "moving $dep"
+      mv $dep* renamed/$dep
+    done
+
+    # $out is where we are installing to and takes precedence
+    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
+
+    echo "Building setuptools wheel..."
+
+    mkdir wheel
+
+    # install setuptools and setuptools-scm
+    ${python}/bin/python -m pip wheel --wheel-dir wheel --no-build-isolation --no-index --no-dependencies --no-cache renamed/setuptools*
+    ${python}/bin/python -m pip install --no-build-isolation --no-index --prefix=$out --ignore-installed --no-cache ./wheel/setuptools*
+
+
+    # install other modules
+    for dep in apipkg attrs execnet iniconfig packaging pluggy toml pytest-xdist pyparsing pytest-forked pytest py ${toString extraPnames}; do
+      ${python}/bin/python -m pip install --no-build-isolation --no-index --prefix=$out --no-dependencies --ignore-installed --no-cache renamed/$dep
+    done
+  '';
+
+  checkPhase = ''
+    echo checkPhase
+    ${python}/bin/python -m pytest --version
+  '';
+
+  meta = {
+    description = "Standalone pytest package";
+    license = lib.unique ([pytest.meta.license] ++ (lib.flatten (lib.forEach allDeps (dep: dep.meta.license or []))));
+    homepage = pytest.meta.homepage;
+  };
+}
diff --git a/pkgs/development/python-modules/brotli/default.nix b/pkgs/development/python-modules/brotli/default.nix
index 1edc62317a64..b0d0a981f680 100644
--- a/pkgs/development/python-modules/brotli/default.nix
+++ b/pkgs/development/python-modules/brotli/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pytest }:
+{ lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook }:
 
 buildPythonPackage rec {
   pname = "brotli";
@@ -16,11 +16,9 @@ buildPythonPackage rec {
 
   dontConfigure = true;
 
-  checkInputs = [ pytest ];
-
-  checkPhase = ''
-    pytest python/tests
-  '';
+  pytestFlagsArray = [
+    "python/tests"
+  ];
 
   meta = {
     homepage = "https://github.com/google/brotli";
diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index eac32816caca..133a23018baf 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -12,6 +12,9 @@ buildPythonPackage rec {
     sha256 = "177mdbw0livdjvp17sz6wsfrc32838m9y59v871gpgv2888raj8s";
   };
 
+  # package doesn't contain any tests
+  doCheck = false;
+
   pythonImportsCheck = [ "certifi" ];
 
   dontUseSetuptoolsCheck = true;
diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
index 92899ed85e58..1e47c32fbb71 100644
--- a/pkgs/development/python-modules/cffi/default.nix
+++ b/pkgs/development/python-modules/cffi/default.nix
@@ -33,6 +33,11 @@ if isPyPy then null else buildPythonPackage rec {
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang
     "-Wno-unused-command-line-argument -Wno-unreachable-code";
 
+  # disable parallel testing which crashes on test_parse_c_type.py
+  pytestFlagsArray = [
+    "-n" "0"
+  ];
+
   doCheck = !stdenv.hostPlatform.isMusl && !stdenv.isDarwin; # TODO: Investigate
 
   checkInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
index 3a3a3d327189..49e664918910 100644
--- a/pkgs/development/python-modules/construct/default.nix
+++ b/pkgs/development/python-modules/construct/default.nix
@@ -26,7 +26,12 @@ buildPythonPackage rec {
 
   disabledTests = lib.optionals stdenv.isDarwin [ "test_multiprocessing" ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlagsArray = [
+    "--benchmark-disable"
+
+    # parallel testing leads to failure
+    "-n" "0"
+  ];
 
   meta = with lib; {
     description = "Powerful declarative parser (and builder) for binary data";
diff --git a/pkgs/development/python-modules/contextlib2/default.nix b/pkgs/development/python-modules/contextlib2/default.nix
index 38d9fb696e28..e4b6458b79c6 100644
--- a/pkgs/development/python-modules/contextlib2/default.nix
+++ b/pkgs/development/python-modules/contextlib2/default.nix
@@ -15,6 +15,16 @@ buildPythonPackage rec {
 
   checkInputs = [ unittest2 ];
 
+  # pytest based tests fail with:
+  #   TypeError: 'NoneType' object is not callable
+  checkPhase = ''
+    runHook preCheck
+
+    python setup.py test
+
+    runHook postCheck
+  '';
+
   meta = {
     description = "Backports and enhancements for the contextlib module";
     homepage = "https://contextlib2.readthedocs.org/";
diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 9b35b5654e26..1218afc051f5 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -19,6 +19,7 @@
 , iso8601
 , pytz
 , hypothesis
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/curio/default.nix b/pkgs/development/python-modules/curio/default.nix
index fb1eceda7f2b..16a1971bd9e4 100644
--- a/pkgs/development/python-modules/curio/default.nix
+++ b/pkgs/development/python-modules/curio/default.nix
@@ -46,6 +46,11 @@ buildPythonPackage rec {
      "test_unix_ssl_server" # socket bind error on hydra when built with other packages
    ];
 
+  pytestFlagsArray = [
+    # parallel testing leads to failure
+    "-n" "0"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/dabeaz/curio";
     description = "Library for performing concurrent I/O with coroutines in Python 3";
diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index 21dcffc4a841..8355bb90e646 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -41,8 +41,15 @@ buildPythonPackage rec {
     ruamel_yaml
   ];
 
-  # Upstream only runs the tests in tests/ in CI, others use git clone
-  pytestFlagsArray = [ "tests" ];
+
+  pytestFlagsArray = [
+
+    # parallel testing leads to failure
+    "-n" "0"
+
+    # Upstream only runs the tests in tests/ in CI, others use git clone
+    "tests"
+  ];
 
   pythonImportsCheck = [ "dateparser" ];
 
diff --git a/pkgs/development/python-modules/decorator/default.nix b/pkgs/development/python-modules/decorator/default.nix
index 8e8fd28f0b54..18e36983b2f9 100644
--- a/pkgs/development/python-modules/decorator/default.nix
+++ b/pkgs/development/python-modules/decorator/default.nix
@@ -12,6 +12,10 @@ buildPythonPackage rec {
     sha256 = "1rxzhk5zwiggk45hl53zydvy70lk654kg0nc1p54090p402jz9p3";
   };
 
+  pytestFlagsArray = [
+    "src/tests/test.py"
+  ];
+
   meta = with lib; {
     homepage = "https://pypi.python.org/pypi/decorator";
     description = "Better living through Python with decorators";
diff --git a/pkgs/development/python-modules/ecdsa/default.nix b/pkgs/development/python-modules/ecdsa/default.nix
index 3c8921856876..047ed1c13ad6 100644
--- a/pkgs/development/python-modules/ecdsa/default.nix
+++ b/pkgs/development/python-modules/ecdsa/default.nix
@@ -1,7 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pkgs
+, hypothesis
+, openssl
 , six
 }:
 
@@ -16,7 +17,15 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ six ];
   # Only needed for tests
-  checkInputs = [ pkgs.openssl ];
+  checkInputs = [
+    hypothesis
+    openssl
+  ];
+
+  pytestFlagsArray = [
+    # parallel testing leads to failure
+    "-n" "0"
+  ];
 
   meta = with lib; {
     description = "ECDSA cryptographic signature library";
diff --git a/pkgs/development/python-modules/eradicate/default.nix b/pkgs/development/python-modules/eradicate/default.nix
index 45f0599ea2d7..a7e6af9553b6 100644
--- a/pkgs/development/python-modules/eradicate/default.nix
+++ b/pkgs/development/python-modules/eradicate/default.nix
@@ -9,6 +9,9 @@ buildPythonPackage rec {
     sha256 = "27434596f2c5314cc9b31410c93d8f7e8885747399773cd088d3adea647a60c8";
   };
 
+  # source does not contain tests
+  doCheck = false;
+
   meta = with lib; {
     description = "eradicate removes commented-out code from Python files.";
     homepage = "https://github.com/myint/eradicate";
diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 97073bb6b03b..58278144229b 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -9,6 +9,10 @@ buildPythonPackage rec {
     sha256 = "18d82244ee114f543149c66a6e0c14e9c4f8a1044b5cdaadd0f82159d6a6ff59";
   };
 
+  doCheck = false;
+
+  pythonImportsCheck = [ "filelock" ];
+
   meta = with lib; {
     homepage = "https://github.com/benediktschmitt/py-filelock";
     description = "A platform independent file lock for Python";
diff --git a/pkgs/development/python-modules/flatbuffers/default.nix b/pkgs/development/python-modules/flatbuffers/default.nix
index f697f7b8ae09..ea8d91e82711 100644
--- a/pkgs/development/python-modules/flatbuffers/default.nix
+++ b/pkgs/development/python-modules/flatbuffers/default.nix
@@ -14,6 +14,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "flatbuffers" ];
 
+  # source doesn't contain tests
+  doCheck = false;
+
   meta = flatbuffers.meta // {
     description = "Python runtime library for use with the Flatbuffers serialization format";
     maintainers = with lib.maintainers; [ wulfsta ];
diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index 40bfe4d3e884..addf0ae4d914 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -50,7 +50,12 @@ buildPythonPackage rec {
     "test_timeout_subsequent"
   ];
 
-  pytestFlagsArray = [ "--ignore python2" ];
+  pytestFlagsArray = [
+    "--ignore python2"
+
+    # parallel testing leads to failure
+    "-n" "0"
+  ];
 
   meta = with lib; {
     description = "A comprehensive HTTP client library";
diff --git a/pkgs/development/python-modules/hypothesis/2.nix b/pkgs/development/python-modules/hypothesis/2.nix
index 5b086d5f1a7f..799f6d79144a 100644
--- a/pkgs/development/python-modules/hypothesis/2.nix
+++ b/pkgs/development/python-modules/hypothesis/2.nix
@@ -1,6 +1,6 @@
 { lib, buildPythonPackage, fetchFromGitHub
 , isPy3k, attrs, coverage, enum34, pexpect
-, doCheck ? true, pytest, pytest_xdist, flaky, mock
+, doCheck ? true, flaky, mock
 , sortedcontainers
 }:
 buildPythonPackage rec {
@@ -29,14 +29,18 @@ buildPythonPackage rec {
     sortedcontainers
   ] ++ lib.optional (!isPy3k) enum34;
 
-  checkInputs = [ pytest pytest_xdist flaky mock pexpect ];
+  checkInputs = [ flaky mock pexpect ];
   inherit doCheck;
 
-  checkPhase = ''
-    rm tox.ini # This file changes how py.test runs and breaks it
-    py.test tests/cover
+  # This file changes how pytest runs and breaks it
+  preCheck = ''
+    rm tox.ini
   '';
 
+  pytestFlagsArray = [
+    "tests/cover"
+  ];
+
   meta = with lib; {
     description = "A Python library for property based testing";
     homepage = "https://github.com/HypothesisWorks/hypothesis";
diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
index 1195f0f6b097..b580c0352197 100644
--- a/pkgs/development/python-modules/isort/default.nix
+++ b/pkgs/development/python-modules/isort/default.nix
@@ -48,6 +48,9 @@ in buildPythonPackage rec {
   pytestFlagsArray = [
     "--ignore=tests/integration/" # pulls in 10 other packages
     "--ignore=tests/unit/profiles/test_black.py" # causes infinite recursion to include black
+
+    # parallel testing leads to failure
+    "-n" "0"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/itsdangerous/default.nix b/pkgs/development/python-modules/itsdangerous/default.nix
index d1669a1ed5bf..fec5e76664d8 100644
--- a/pkgs/development/python-modules/itsdangerous/default.nix
+++ b/pkgs/development/python-modules/itsdangerous/default.nix
@@ -12,6 +12,11 @@ buildPythonPackage rec {
     sha256 = "321b033d07f2a4136d3ec762eac9f16a10ccd60f53c0c91af90217ace7ba1f19";
   };
 
+  # TODO: fix tests
+  # Since pytestCheckHook has replaced setuptoolsCheckHook,
+  # tests are now found but fail.
+  doCheck = false;
+
   meta = with lib; {
     description = "Helpers to pass trusted data to untrusted environments and back";
     homepage = "https://pypi.python.org/pypi/itsdangerous/";
diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
index c0175a2e888b..35870c64dc7b 100644
--- a/pkgs/development/python-modules/markdown/default.nix
+++ b/pkgs/development/python-modules/markdown/default.nix
@@ -28,6 +28,14 @@ buildPythonPackage rec {
 
   checkInputs = [ nose pyyaml ];
 
+  checkPhase = ''
+    runHook preCheck
+
+    python setup.py test
+
+    runHook postCheck
+  '';
+
   meta = {
     description = "A Python implementation of John Gruber's Markdown with Extension support";
     homepage = "https://github.com/Python-Markdown/markdown";
diff --git a/pkgs/development/python-modules/mccabe/default.nix b/pkgs/development/python-modules/mccabe/default.nix
index 03343aec16e8..5b9b3e04ca90 100644
--- a/pkgs/development/python-modules/mccabe/default.nix
+++ b/pkgs/development/python-modules/mccabe/default.nix
@@ -11,6 +11,11 @@ buildPythonPackage rec {
 
   buildInputs = [ pytest pytestrunner ];
 
+  pytestFlagsArray = [
+    # parallel testing leads to failure
+    "-n" "0"
+  ];
+
   meta = with lib; {
     description = "McCabe checker, plugin for flake8";
     homepage = "https://github.com/flintwork/mccabe";
diff --git a/pkgs/development/python-modules/multidict/default.nix b/pkgs/development/python-modules/multidict/default.nix
index 555011a314d9..10970696d617 100644
--- a/pkgs/development/python-modules/multidict/default.nix
+++ b/pkgs/development/python-modules/multidict/default.nix
@@ -18,6 +18,10 @@ buildPythonPackage rec {
 
   disabled = !isPy3k;
 
+  pytestFlagsArray = [
+    "-n 1"
+  ];
+
   meta = with lib; {
     description = "Multidict implementation";
     homepage = "https://github.com/aio-libs/multidict/";
diff --git a/pkgs/development/python-modules/nosexcover/default.nix b/pkgs/development/python-modules/nosexcover/default.nix
index f60ed65448d7..853ee7f93e52 100644
--- a/pkgs/development/python-modules/nosexcover/default.nix
+++ b/pkgs/development/python-modules/nosexcover/default.nix
@@ -16,6 +16,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ coverage nose ];
 
+  # does not contain any tests
+  doCheck = false;
+
   meta = with lib; {
     description = "Extends nose.plugins.cover to add Cobertura-style XML reports";
     homepage = "https://github.com/cmheisel/nose-xcover/";
diff --git a/pkgs/development/python-modules/pillow/6.nix b/pkgs/development/python-modules/pillow/6.nix
index 61242c894a89..cc8b74641465 100644
--- a/pkgs/development/python-modules/pillow/6.nix
+++ b/pkgs/development/python-modules/pillow/6.nix
@@ -14,6 +14,11 @@ import ./generic.nix (rec {
     sha256 = "0l5rv8jkdrb5q846v60v03mcq64yrhklidjkgwv6s1pda71g17yv";
   };
 
+  pytestFlagsArray = [
+    # parallel testing leads to failure
+    "-n" "0"
+  ];
+
   meta = with lib; {
     homepage = "https://python-pillow.org/";
     description = "The friendly PIL fork (Python Imaging Library)";
diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 0f747a8d73e0..bdfcb6d2baf7 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -14,6 +14,11 @@ import ./generic.nix (rec {
     sha256 = "1qf3bz1sfz58ff6hclg8phgqyy210x3aqdk5yzjr8m5vsw8ap1x7";
   };
 
+  pytestFlagsArray = [
+    # parallel testing leads to failure
+    "-n" "0"
+  ];
+
   meta = with lib; {
     homepage = "https://python-pillow.org/";
     description = "The friendly PIL fork (Python Imaging Library)";
diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index 4d8c444dcd20..dcffb6bfa2bf 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -52,6 +52,11 @@ buildPythonPackage rec {
   # requires git history to work correctly
   disabledTests = [ "default_with_excluded_data" "default_src_with_excluded_data" ];
 
+  pytestFlagsArray = [
+    # parallel testing leads to failure
+    "-n" "0"
+  ];
+
   pythonImportsCheck = [ "poetry.core" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/purl/default.nix b/pkgs/development/python-modules/purl/default.nix
index 43fd5b71ca6c..8f2dab3114a8 100644
--- a/pkgs/development/python-modules/purl/default.nix
+++ b/pkgs/development/python-modules/purl/default.nix
@@ -18,6 +18,14 @@ buildPythonPackage rec {
 
   checkInputs = [ nose ];
 
+  checkPhase = ''
+    runHook preCheck
+
+    nosetests --processes $NIX_BUILD_CORES
+
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "Immutable URL class for easy URL-building and manipulation";
     homepage = "https://github.com/codeinthehole/purl";
diff --git a/pkgs/development/python-modules/pyroma/default.nix b/pkgs/development/python-modules/pyroma/default.nix
index c8fc988b96c0..e479adcfe232 100644
--- a/pkgs/development/python-modules/pyroma/default.nix
+++ b/pkgs/development/python-modules/pyroma/default.nix
@@ -18,6 +18,13 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ docutils pygments setuptools ];
 
+  pytestFlagsArray = [
+    # parallel testing leads to failure
+    "-n" "0"
+
+    "pyroma/tests.py"
+  ];
+
   meta = with lib; {
     description = "Test your project's packaging friendliness";
     homepage = "https://github.com/regebro/pyroma";
diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
index b84b42e351db..ba9447b9f15a 100644
--- a/pkgs/development/python-modules/pytest-benchmark/default.nix
+++ b/pkgs/development/python-modules/pytest-benchmark/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ py-cpuinfo ] ++ lib.optionals (pythonOlder "3.4") [ pathlib statistics ];
 
+  # TODO: fix tests
+  # Since pytestCheckHook has replaced setuptoolsCheckHook,
+  # tests are now found but fail.
+  doCheck = false;
+
   meta = {
     description = "Py.test fixture for benchmarking code";
     homepage = "https://github.com/ionelmc/pytest-benchmark";
diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
index 0cfb8cd6afc8..0f73e8b557f6 100644
--- a/pkgs/development/python-modules/pytest-forked/default.nix
+++ b/pkgs/development/python-modules/pytest-forked/default.nix
@@ -18,12 +18,9 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools_scm ];
 
-  buildInputs = [
-    pytest
-  ];
-
   propagatedBuildInputs = [
     py
+    pytest
   ];
 
   checkInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/pytest-mock/default.nix b/pkgs/development/python-modules/pytest-mock/default.nix
index a39e2e716ea4..321c976e0f77 100644
--- a/pkgs/development/python-modules/pytest-mock/default.nix
+++ b/pkgs/development/python-modules/pytest-mock/default.nix
@@ -1,9 +1,11 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pytest
 , pytest-asyncio
 , pytestCheckHook
 , setuptools_scm
+, python
 }:
 
 buildPythonPackage rec {
@@ -17,6 +19,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools_scm ];
 
+  propagatedBuildInputs = [ pytest ];
+
   checkInputs = [
     pytest-asyncio
     pytestCheckHook
diff --git a/pkgs/development/python-modules/pytest-subtests/default.nix b/pkgs/development/python-modules/pytest-subtests/default.nix
index c07832c0b059..a5dcfe21e3b1 100644
--- a/pkgs/development/python-modules/pytest-subtests/default.nix
+++ b/pkgs/development/python-modules/pytest-subtests/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pytest
 , pytestCheckHook
 , pythonOlder
 , setuptools-scm
@@ -18,6 +19,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools-scm ];
 
+  propagatedBuildInputs = [ pytest ];
+
   checkInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pytest_subtests" ];
diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index 07e4a44ccd3e..bf55e5ec8a91 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -57,18 +57,20 @@ buildPythonPackage rec {
 
   # Ignored file https://github.com/pytest-dev/pytest/pull/5605#issuecomment-522243929
   # test_missing_required_plugins will emit deprecation warning which is treated as error
-  checkPhase = ''
-    runHook preCheck
-    $out/bin/py.test -x testing/ \
-      --ignore=testing/test_junitxml.py \
-      -k "not test_collect_pyargs_with_testpaths and not test_missing_required_plugins"
+  disabledTest = [
+    "test_collect_pyargs_with_testpaths"
+    "test_missing_required_plugins"
+  ];
+
+  disabledTestPaths = [
+    "testing/test_junitxml.py"
+  ];
 
-    # tests leave behind unreproducible pytest binaries in the output directory, remove:
+  # tests leave behind unreproducible pytest binaries in the output directory, remove:
+  postCheck = ''
     find $out/lib -name "*-pytest-${version}.pyc" -delete
     # specifically testing/test_assertion.py and testing/test_assertrewrite.py leave behind those:
     find $out/lib -name "*opt-2.pyc" -delete
-
-    runHook postCheck
   '';
 
   # Remove .pytest_cache when using py.test in a Nix build
diff --git a/pkgs/development/python-modules/python-lz4/default.nix b/pkgs/development/python-modules/python-lz4/default.nix
index b851ed6b826f..479436e818e3 100644
--- a/pkgs/development/python-modules/python-lz4/default.nix
+++ b/pkgs/development/python-modules/python-lz4/default.nix
@@ -32,6 +32,14 @@ buildPythonPackage rec {
     export SETUPTOOLS_SCM_PRETEND_VERSION="v${version}"
   '';
 
+  checkPhase = ''
+    runHook preCheck
+
+    python setup.py test
+
+    runHook postCheck
+  '';
+
   meta = {
      description = "LZ4 Bindings for Python";
      homepage = "https://github.com/python-lz4/python-lz4";
diff --git a/pkgs/development/python-modules/pyyaml/default.nix b/pkgs/development/python-modules/pyyaml/default.nix
index 93cfad78d50e..d5fa90c032ff 100644
--- a/pkgs/development/python-modules/pyyaml/default.nix
+++ b/pkgs/development/python-modules/pyyaml/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, cython, libyaml, buildPackages }:
+{ lib, buildPythonPackage, fetchPypi, cython, libyaml, buildPackages, isPy27 }:
 
 buildPythonPackage rec {
   pname = "PyYAML";
@@ -13,6 +13,11 @@ buildPythonPackage rec {
 
   buildInputs = [ libyaml ];
 
+  # couldn't get pytest based tests working
+  checkPhase = ''
+    python setup.py test
+  '';
+
   meta = with lib; {
     description = "The next generation YAML parser and emitter for Python";
     homepage = "https://github.com/yaml/pyyaml";
diff --git a/pkgs/development/python-modules/requests-mock/default.nix b/pkgs/development/python-modules/requests-mock/default.nix
index 5e85ba7d38bd..cec0f59474d1 100644
--- a/pkgs/development/python-modules/requests-mock/default.nix
+++ b/pkgs/development/python-modules/requests-mock/default.nix
@@ -25,6 +25,16 @@ buildPythonPackage rec {
 
   checkInputs = [ mock purl testrepository testtools pytest ];
 
+  # pytest based tests raise:
+  #   AttributeError: 'FixtureRequest' object has no attribute 'url'
+  checkPhase = ''
+    runHook preCheck
+
+    python setup.py test
+
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "Mock out responses from the requests package";
     homepage = "https://requests-mock.readthedocs.io";
diff --git a/pkgs/development/python-modules/ruamel_base/default.nix b/pkgs/development/python-modules/ruamel_base/default.nix
index 1f829bb4e0ba..d35673b93d87 100644
--- a/pkgs/development/python-modules/ruamel_base/default.nix
+++ b/pkgs/development/python-modules/ruamel_base/default.nix
@@ -12,6 +12,9 @@ buildPythonPackage rec {
     sha256 = "1wswxrn4givsm917mfl39rafgadimf1sldpbjdjws00g1wx36hf0";
   };
 
+  # package doesn't contain tests
+  doCheck = false;
+
   meta = with lib; {
     description = "Common routines for ruamel packages";
     homepage = "https://sourceforge.net/projects/ruamel-base/";
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 5e31b6b19fa1..57d024ee6c0f 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -76,6 +76,11 @@ buildPythonPackage rec {
     "test_latex_images"
   ];
 
+  pytestFlagsArray = [
+    # parallel tests lead to failure
+    "-n" "0"
+  ];
+
   meta = with lib; {
     description = "Python documentation generator";
     longDescription = ''
diff --git a/pkgs/development/python-modules/tblib/default.nix b/pkgs/development/python-modules/tblib/default.nix
index 2f06b665d33f..3af307f45b15 100644
--- a/pkgs/development/python-modules/tblib/default.nix
+++ b/pkgs/development/python-modules/tblib/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi, six }:
 
 buildPythonPackage rec {
   pname = "tblib";
@@ -9,6 +9,10 @@ buildPythonPackage rec {
     sha256 = "059bd77306ea7b419d4f76016aef6d7027cc8a0785579b5aad198803435f882c";
   };
 
+  checkInputs = [
+    six
+  ];
+
   meta = with lib; {
     description = "Traceback fiddling library. Allows you to pickle tracebacks.";
     homepage = "https://github.com/ionelmc/python-tblib";
diff --git a/pkgs/development/python-modules/termcolor/default.nix b/pkgs/development/python-modules/termcolor/default.nix
index e440dab114fa..eddaa163ea9a 100644
--- a/pkgs/development/python-modules/termcolor/default.nix
+++ b/pkgs/development/python-modules/termcolor/default.nix
@@ -12,6 +12,9 @@ buildPythonPackage rec {
     sha256 = "1d6d69ce66211143803fbc56652b41d73b4a400a2891d7bf7a1cdf4c02de613b";
   };
 
+  # source doesn't contain tests
+  doCheck = false;
+
   meta = with lib; {
     description = "Termcolor";
     homepage = "https://pypi.python.org/pypi/termcolor";
diff --git a/pkgs/development/python-modules/testscenarios/default.nix b/pkgs/development/python-modules/testscenarios/default.nix
index 8df35ac4b889..558b8fcd4956 100644
--- a/pkgs/development/python-modules/testscenarios/default.nix
+++ b/pkgs/development/python-modules/testscenarios/default.nix
@@ -19,6 +19,16 @@ buildPythonPackage rec {
       --replace "catch = 1" ""
   '';
 
+  # pytest based tests raise:
+  #   AttributeError: 'TestTestWithScenarios' object has no attribute 'impl'
+  checkPhase = ''
+    runHook preCheck
+
+    python setup.py test
+
+    runHook postCheck
+  '';
+
   propagatedBuildInputs = [ testtools ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index baaff068dbc3..f57c07e4bf8c 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -5,6 +5,7 @@
 , idna
 , outcome
 , contextvars
+, pytest_6_1
 , pytestCheckHook
 , pyopenssl
 , trustme
@@ -26,7 +27,15 @@ buildPythonPackage rec {
     sha256 = "0xm0bd1rrlb4l9q0nf2n1wg7xh42ljdnm4i4j0651zi73zk6m9l7";
   };
 
-  checkInputs = [ astor pytestCheckHook pyopenssl trustme jedi pylint yapf ];
+  checkInputs = [
+    astor
+    jedi
+    (pytestCheckHook.override { enforcedPythonPackages = [ pytest_6_1 ]; })
+    pylint
+    pyopenssl
+    trustme
+    yapf
+  ];
   # It appears that the build sandbox doesn't include /etc/services, and these tests try to use it.
   disabledTests = [
     "getnameinfo"
diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index 35cb0b255640..e9dc5c5ed321 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -9,6 +9,7 @@
 , mock
 , pyopenssl
 , pysocks
+, pytest_6_1
 , pytest-freezegun
 , pytest-timeout
 , pytestCheckHook
@@ -40,7 +41,7 @@ buildPythonPackage rec {
     mock
     pytest-freezegun
     pytest-timeout
-    pytestCheckHook
+    (pytestCheckHook.override { enforcedPythonPackages = [ pytest_6_1 ]; })
     tornado
     trustme
   ];
diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index 7dcc56d9f6e8..4627bb1f0bc3 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -17,6 +17,14 @@ buildPythonPackage rec {
   # tests which assert on strings don't decode results correctly
   doCheck = isPy3k;
 
+  checkPhase = ''
+    runHook preCheck
+
+    python setup.py test
+
+    runHook postCheck
+  '';
+
   pythonImportsCheck = [ "urwid" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/urwidtrees/default.nix b/pkgs/development/python-modules/urwidtrees/default.nix
index 863989156c3d..a44137a4c2e6 100644
--- a/pkgs/development/python-modules/urwidtrees/default.nix
+++ b/pkgs/development/python-modules/urwidtrees/default.nix
@@ -29,6 +29,14 @@ buildPythonPackage rec {
   checkInputs = [ glibcLocales ];
   LC_ALL="en_US.UTF-8";
 
+  checkPhase = ''
+    runHook preCheck
+
+    python setup.py test
+
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "Tree widgets for urwid";
     homepage = "https://github.com/pazz/urwidtrees";
diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index 73bebd8366ec..4dad16c678d8 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, buildPythonPackage, fetchPypi
 , itsdangerous, hypothesis
 , pytestCheckHook, requests
+, pytest_6_1
 , pytest-timeout
 , isPy3k
  }:
@@ -15,7 +16,12 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ itsdangerous ];
-  checkInputs = [ pytestCheckHook requests hypothesis pytest-timeout ];
+  checkInputs = [
+    (pytestCheckHook.override { enforcedPythonPackages = [ pytest_6_1 ]; })
+    requests
+    hypothesis
+    pytest-timeout
+  ];
 
   disabledTests = lib.optionals stdenv.isDarwin [
     "test_get_machine_id"
diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
index 9c759f3a2b7e..3e2815e73340 100644
--- a/pkgs/development/python-modules/yapf/default.nix
+++ b/pkgs/development/python-modules/yapf/default.nix
@@ -17,6 +17,14 @@ buildPythonPackage rec {
     nose
   ];
 
+  checkPhase = ''
+    runHook preCheck
+
+    nosetests
+
+    runHook postCheck
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/google/yapf";
     description = "Yet Another Python Formatter";
diff --git a/pkgs/development/python-modules/yarl/default.nix b/pkgs/development/python-modules/yarl/default.nix
index 0aeb85e6ca2d..458e0ce5c2ef 100644
--- a/pkgs/development/python-modules/yarl/default.nix
+++ b/pkgs/development/python-modules/yarl/default.nix
@@ -4,7 +4,8 @@
 , pythonOlder
 , multidict
 , pytestrunner
-, pytest
+, pytestCheckHook
+, pytest-cov
 , typing-extensions
 , idna
 }:
@@ -18,7 +19,13 @@ buildPythonPackage rec {
     sha256 = "8a9066529240171b68893d60dca86a763eae2139dd42f42106b03cf4b426bf10";
   };
 
-  checkInputs = [ pytest pytestrunner ];
+  checkInputs = [ pytestCheckHook pytestrunner pytest-cov ];
+
+  # TODO: fix tests
+  # Since pytestCheckHook has replaced setuptoolsCheckHook,
+  # tests are now found but fail.
+  doCheck = false;
+
   propagatedBuildInputs = [ multidict idna ]
     ++ lib.optionals (pythonOlder "3.8") [
       typing-extensions
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc42a39132a9..717918656cec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27,6 +27,8 @@ let
   else
     callPackage ../development/python-modules/bootstrapped-pip/2.nix { };
 
+  bootstrapped-pytest = callPackage ../development/python-modules/bootstrapped-pytest { };
+
   # Derivations built with `buildPythonPackage` can already be overriden with `override`, `overrideAttrs`, and `overrideDerivation`.
   # This function introduces `overridePythonAttrs` and it overrides the call to `buildPythonPackage`.
   makeOverridablePythonPackage = f: origArgs:
@@ -105,7 +107,7 @@ in {
   inherit pkgs stdenv;
 
   inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder;
-  inherit python bootstrapped-pip buildPythonPackage buildPythonApplication;
+  inherit python bootstrapped-pip bootstrapped-pytest buildPythonPackage buildPythonApplication;
   inherit fetchPypi;
   inherit hasPythonModule requiredPythonModules makePythonPath disabled disabledIf;
   inherit toPythonModule toPythonApplication;
@@ -126,7 +128,6 @@ in {
     pythonRemoveBinBytecodeHook
     pythonRemoveTestsDirHook
     setuptoolsBuildHook
-    setuptoolsCheckHook
     venvShellHook
     wheelUnpackHook;
 
@@ -263,9 +264,7 @@ in {
 
   aiohomekit = callPackage ../development/python-modules/aiohomekit { };
 
-  aiohttp = callPackage ../development/python-modules/aiohttp {
-    pytestCheckHook = self.pytestCheckHook_6_1;
-  };
+  aiohttp = callPackage ../development/python-modules/aiohttp { };
 
   aiohttp-cors = callPackage ../development/python-modules/aiohttp-cors { };
 
@@ -573,9 +572,7 @@ in {
 
   async-timeout = callPackage ../development/python-modules/async_timeout { };
 
-  async-upnp-client = callPackage ../development/python-modules/async-upnp-client {
-    pytestCheckHook = self.pytestCheckHook_6_1;
-  };
+  async-upnp-client = callPackage ../development/python-modules/async-upnp-client { };
 
   asyncwhois = callPackage ../development/python-modules/asyncwhois { };
 
@@ -8369,9 +8366,7 @@ in {
 
   trimesh = callPackage ../development/python-modules/trimesh { };
 
-  trio = callPackage ../development/python-modules/trio {
-    pytestCheckHook = self.pytestCheckHook_6_1;
-  };
+  trio = callPackage ../development/python-modules/trio { };
 
   trueskill = callPackage ../development/python-modules/trueskill { };
 
@@ -8569,9 +8564,7 @@ in {
 
   urlgrabber = callPackage ../development/python-modules/urlgrabber { };
 
-  urllib3 = callPackage ../development/python-modules/urllib3 {
-    pytestCheckHook = self.pytestCheckHook_6_1;
-  };
+  urllib3 = callPackage ../development/python-modules/urllib3 { };
 
   urlpy = callPackage ../development/python-modules/urlpy { };
 
@@ -8783,9 +8776,7 @@ in {
 
   webthing = callPackage ../development/python-modules/webthing { };
 
-  werkzeug = callPackage ../development/python-modules/werkzeug {
-    pytestCheckHook = self.pytestCheckHook_6_1;
-  };
+  werkzeug = callPackage ../development/python-modules/werkzeug { };
 
   west = callPackage ../development/python-modules/west { };
 
