From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pysyncobj: add changelog to meta
Date: Wed, 01 Feb 2023 07:03:17 +0000
Message-ID: <213921.patch.460e36f0edb9@nixpkgs.nixlore.dev>
In-Reply-To: <213921@nixpkgs.nixlore.dev>
References: <213921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213921/commits/460e36f0edb937c510602bc2bcaab83209f3b663
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysyncobj/default.nix           | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysyncobj/default.nix b/pkgs/development/python-modules/pysyncobj/default.nix
index ae670c709a32..58b4343ed8e0 100644
--- a/pkgs/development/python-modules/pysyncobj/default.nix
+++ b/pkgs/development/python-modules/pysyncobj/default.nix
@@ -1,26 +1,34 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pysyncobj";
   version = "0.3.11";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "bakwc";
     repo = "PySyncObj";
-    rev = version;
-    sha256 = "sha256-MsyEDRla+okamffm78hoC2OwhjHLvCDQeZCzPZPbGy4=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-MsyEDRla+okamffm78hoC2OwhjHLvCDQeZCzPZPbGy4=";
   };
 
   # Tests require network features
   doCheck = false;
-  pythonImportsCheck = [ "pysyncobj" ];
+
+  pythonImportsCheck = [
+    "pysyncobj"
+  ];
 
   meta = with lib; {
     description = "Python library for replicating your class";
     homepage = "https://github.com/bakwc/PySyncObj";
+    changelog = "https://github.com/bakwc/PySyncObj/releases/tag/${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
