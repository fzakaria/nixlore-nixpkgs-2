From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python{27,310}Packages.ciso8601: remove unittest2, break on Python 2 (#203984)
Date: Sat, 10 Dec 2022 09:53:20 +0000
Message-ID: <205430.patch.6fc43b518297@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/6fc43b5182977d995c0be4747c2068aa26b6860a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ciso8601/default.nix          | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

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
