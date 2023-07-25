From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] python3Packages.werkzeug: 2.2.3 -> 2.3.6
Date: Tue, 25 Jul 2023 05:57:04 +0000
Message-ID: <245320.patch.5616913bb3a7@nixpkgs.nixlore.dev>
In-Reply-To: <245320@nixpkgs.nixlore.dev>
References: <245320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245320/commits/5616913bb3a7c4243f5cc56e88852ed944f33508
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/werkzeug/default.nix       | 51 +++++++++----------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index e5b6a93eae6d..d10360939dca 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -1,64 +1,63 @@
 { lib
-, stdenv
 , buildPythonPackage
 , pythonOlder
-, fetchPypi
+, fetchFromGitHub
+, setuptools
 , watchdog
 , ephemeral-port-reserve
 , pytest-timeout
 , pytest-xprocess
 , pytestCheckHook
 , markupsafe
-# for passthru.tests
-, moto, sentry-sdk
+  # for passthru.tests
+, moto
+, sentry-sdk
 }:
 
 buildPythonPackage rec {
   pname = "werkzeug";
-  version = "2.2.3";
-  format = "setuptools";
+  version = "2.3.6";
+  format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    pname = "Werkzeug";
-    inherit version;
-    hash = "sha256-LhzMlBfU2jWLnebxdOOsCUOR6h1PvvLWZ4ZdgZ39Cv4=";
+  src = fetchFromGitHub {
+    owner = "pallets";
+    repo = "werkzeug";
+    rev = "refs/tags/${version}";
+    hash = "sha256-+7WJJbeoVSzhbHn4mkoxIMnu6IHyTjfbK/N167Zv1mU=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     markupsafe
-  ] ++ lib.optionals (!stdenv.isDarwin) [
-    # watchdog requires macos-sdk 10.13+
-    watchdog
   ];
 
   nativeCheckInputs = [
     ephemeral-port-reserve
-    pytest-timeout
     pytest-xprocess
+    pytest-timeout
     pytestCheckHook
-  ];
-
-  disabledTests = lib.optionals stdenv.isDarwin [
-    "test_get_machine_id"
-  ];
+  ] ++ passthru.optional-dependencies.watchdog;
 
   disabledTestPaths = [
     # ConnectionRefusedError: [Errno 111] Connection refused
+    "tests/test_debug.py"
     "tests/test_serving.py"
-  ];
-
-  pytestFlagsArray = [
-    # don't run tests that are marked with filterwarnings, they fail with
-    # warnings._OptionError: unknown warning category: 'pytest.PytestUnraisableExceptionWarning'
-    "-m 'not filterwarnings'"
+    "tests/middleware/test_http_proxy.py"
   ];
 
   passthru.tests = {
     inherit moto sentry-sdk;
   };
 
+  passthru.optional-dependencies = {
+    watchdog = [ watchdog ];
+  };
+
   meta = with lib; {
     homepage = "https://palletsprojects.com/p/werkzeug/";
     description = "The comprehensive WSGI web application library";
