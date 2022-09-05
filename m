From: "ento" <ento+github@i.pearlwaffles.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pip-tools: Fix test failure on Python 3.10
Date: Mon, 05 Sep 2022 06:25:49 +0000
Message-ID: <189810.patch.cab283dc92a1@nixpkgs.nixlore.dev>
In-Reply-To: <189810@nixpkgs.nixlore.dev>
References: <189810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189810/commits/cab283dc92a15b12a3cb5f165a6c1be3fd590b6d
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.10.6 shipped a fix for ensurepip's bug with environment
isolation. This caused a previous workaround for test failures,
which was targeted specifically against ensurepip's bug,
to become obsolete, exposing a different failure mode.
---
 .../python-modules/pip-tools/default.nix      | 34 ++++++++++++++++++-
 .../fix-setup-py-bad-syntax-detection.patch   | 12 +++++++
 2 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 60c3fef03da9..21d8498c367a 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -15,6 +15,33 @@
 , wheel
 }:
 
+let
+  # In some test cases, the `build` package needs to be able to `pip install`
+  # the `wheel` package [1]. Since we cannot provide network access, we create a
+  # derivation that holds a .whl of the `wheel` package and specify it as a
+  # `--find-links` directory. This is done by the `fix-setup-py-bad-syntax-detection`
+  # patch that uses the `NIX_PIP_FIND_LINKS` env var exported by the `preCheck`
+  # script.
+  #
+  # [1] How and why that is the case:
+  # * `build.util.project_wheel_metadata()`, a function called by pip-compile,
+  #   creates an isolated build environment using `venv`. However, virtualenvs
+  #   created by `venv` doesn't have `wheel` installed.
+  # * After creating a build environment, `project_wheel_metadata()` runs
+  #   `pip install -r` to install the packages required by the build backend.
+  # * `build` falls back to its default build backend when a project doesn't
+  #   define one, which is the case with some of the test cases.
+  # * The default build backend's `requires` list includes the `wheel` package`.
+  # * Because `wheel` is missing from the build environment, `pip` tries
+  #   to install it.
+  wheelhouse = wheel.overrideAttrs (old: {
+    name = "pip-tools-build-wheelhouse";
+    installPhase = ''
+      mkdir -p $out
+      cp dist/*.whl $out
+    '';
+  });
+in
 buildPythonPackage rec {
   pname = "pip-tools";
   version = "6.8.0";
@@ -27,6 +54,8 @@ buildPythonPackage rec {
     hash = "sha256-Oeiu5GVEbgInjYDb69QyXR3YYzJI9DITxzol9Y59ilU=";
   };
 
+  patches = [ ./fix-setup-py-bad-syntax-detection.patch ];
+
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -45,9 +74,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  preCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+  preCheck = (lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
     # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
     export no_proxy='*';
+  '') + ''
+    # Used by ./fix-setup-py-bad-syntax-detection.patch
+    export NIX_PIP_FIND_LINKS=${wheelhouse}
   '';
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch b/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch
new file mode 100644
index 000000000000..bf647c964750
--- /dev/null
+++ b/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/test_cli_compile.py b/tests/test_cli_compile.py
+index 72acd52..0fe6963 100644
+--- a/tests/test_cli_compile.py
++++ b/tests/test_cli_compile.py
+@@ -1054,6 +1054,7 @@ def test_filter_pip_markers(pip_conf, runner):
+     assert "unknown_package" not in out.stderr
+ 
+ 
++@mock.patch.dict(os.environ, {"PIP_FIND_LINKS": os.environ["NIX_PIP_FIND_LINKS"]})
+ def test_bad_setup_file(runner):
+     with open("setup.py", "w") as package:
+         package.write("BAD SYNTAX")
