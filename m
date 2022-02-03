From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pamela: enable tests
Date: Thu, 03 Feb 2022 22:16:05 +0000
Message-ID: <158056.patch.4d44fbb6592f@nixpkgs.nixlore.dev>
In-Reply-To: <158056@nixpkgs.nixlore.dev>
References: <158056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158056/commits/4d44fbb6592f3be64a24bdcc6bc775c4659e16bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pamela/default.nix         | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pamela/default.nix b/pkgs/development/python-modules/pamela/default.nix
index 7fd62dae2cd9..2d0e5c1c9650 100644
--- a/pkgs/development/python-modules/pamela/default.nix
+++ b/pkgs/development/python-modules/pamela/default.nix
@@ -1,30 +1,50 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pkgs
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pamela";
   version = "1.0.0";
+  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "65c9389bef7d1bb0b168813b6be21964df32016923aac7515bdf05366acbab6c";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "minrk";
+    repo = pname;
+    rev = version;
+    hash = "sha256-eYO9ujXj5LT+fqSJy79Gw114THmdlA3/vnK5cK3h4zE=";
   };
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   postUnpack = ''
     substituteInPlace $sourceRoot/pamela.py --replace \
       'find_library("pam")' \
       '"${lib.getLib pkgs.pam}/lib/libpam.so"'
   '';
 
-  doCheck = false;
+  disabledTests = [
+    # Tests don't work in the sandbox
+    "test_environment"
+    "test_session"
+  ];
+
+  pythonImportsCheck = [
+    "pamela"
+  ];
 
   meta = with lib; {
     description = "PAM interface using ctypes";
     homepage = "https://github.com/minrk/pamela";
     license = licenses.mit;
-  };
+    maintainers = with maintainers; [ ];
 
+  };
 }
