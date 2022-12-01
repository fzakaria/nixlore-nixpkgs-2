From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python{27,310}Packages.ciso8601: constrain unittest2 to python2
Date: Thu, 01 Dec 2022 18:57:26 +0000
Message-ID: <203984.patch.3f9ff825826d@nixpkgs.nixlore.dev>
In-Reply-To: <203984@nixpkgs.nixlore.dev>
References: <203984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203984/commits/3f9ff825826d8983a0e410f783c564bcc0d05c89
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ciso8601/default.nix          | 16 ++++++++++++----
 .../python2-modules/ciso8601/default.nix         |  7 +++++++
 pkgs/top-level/python2-packages.nix              |  4 ++++
 3 files changed, 23 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python2-modules/ciso8601/default.nix

diff --git a/pkgs/development/python-modules/ciso8601/default.nix b/pkgs/development/python-modules/ciso8601/default.nix
index 79afe8500072..0c9a08d33a4f 100644
--- a/pkgs/development/python-modules/ciso8601/default.nix
+++ b/pkgs/development/python-modules/ciso8601/default.nix
@@ -1,14 +1,15 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, setuptools
+, pytestCheckHook
 , pytz
-, unittest2
-, isPy27
 }:
 
 buildPythonPackage rec {
   pname = "ciso8601";
   version = "2.2.0";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "closeio";
@@ -17,10 +18,17 @@ buildPythonPackage rec {
     sha256 = "sha256-TqB1tQDgCkXu+QuzP6yBEH/xHxhhD/kGR2S0I8Osc5E=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   checkInputs = [
+    pytestCheckHook
     pytz
-  ] ++ lib.optionals (isPy27) [
-    unittest2
+  ];
+
+  pytestFlagsArray = [
+    "tests/tests.py"
   ];
 
   pythonImportsCheck = [ "ciso8601" ];
diff --git a/pkgs/development/python2-modules/ciso8601/default.nix b/pkgs/development/python2-modules/ciso8601/default.nix
new file mode 100644
index 000000000000..ece9dc571e28
--- /dev/null
+++ b/pkgs/development/python2-modules/ciso8601/default.nix
@@ -0,0 +1,7 @@
+{ ciso8601, unittest2 }:
+
+ciso8601.overridePythonAttrs (oldAttrs: {
+  checkInputs = oldAttrs.checkInputs ++ [
+    unittest2
+  ];
+})
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 773f8d860f0a..fb3f46e45d18 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -19,6 +19,10 @@ with self; with super; {
 
   cheetah = callPackage ../development/python2-modules/cheetah { };
 
+  ciso8601 = callPackage ../development/python2-modules/ciso8601 {
+    inherit ciso8601;
+  };
+
   configparser = callPackage ../development/python2-modules/configparser { };
 
   construct = callPackage ../development/python2-modules/construct { };
