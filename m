From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.furl: 2.1.0 -> 2.1.2
Date: Wed, 07 Jul 2021 14:25:55 +0000
Message-ID: <129540.patch.992fb225732a@nixpkgs.nixlore.dev>
In-Reply-To: <129540@nixpkgs.nixlore.dev>
References: <129540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129540/commits/992fb225732a32365e0ef5d951ba4167d81ccc7b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/furl/default.nix            | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
index da52bfb8fbcd..c3c45e48d663 100644
--- a/pkgs/development/python-modules/furl/default.nix
+++ b/pkgs/development/python-modules/furl/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , flake8
 , orderedmultidict
 , pytestCheckHook
@@ -10,21 +9,13 @@
 
 buildPythonPackage rec {
   pname = "furl";
-  version = "2.1.0";
+  version = "2.1.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "08dnw3bs1mk0f1ccn466a5a7fi1ivwrp0jspav9arqpf3wd27q60";
+    sha256 = "sha256-99ujPq++59vIOWNTSyXnL4FsztSKxTGR7mC/zGKTORg=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "tests_overcome_bpo42967.patch";
-      url = "https://github.com/gruns/furl/files/6030371/tests_overcome_bpo42967.patch.txt";
-      sha256 = "1l0lxmcp9x73kxy0ky2bh7zxa4n1cf1qxyyax97n90d1s3dc7k2q";
-    })
-  ];
-
   propagatedBuildInputs = [
     orderedmultidict
     six
@@ -35,11 +26,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-     # see https://github.com/gruns/furl/issues/121
-    "join"
-  ];
-
   pythonImportsCheck = [ "furl" ];
 
   meta = with lib; {
