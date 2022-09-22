From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apsw: 3.39.2.1 -> 3.39.3.0
Date: Thu, 22 Sep 2022 08:37:18 +0000
Message-ID: <192402.patch.749f0fd1f6d3@nixpkgs.nixlore.dev>
In-Reply-To: <192402@nixpkgs.nixlore.dev>
References: <192402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192402/commits/749f0fd1f6d3d011fdd37f48bf4dd8f1e7b8c12b
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove now-included patch

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/apsw/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
index 8e8cab580ea8..3ee5d9076cd2 100644
--- a/pkgs/development/python-modules/apsw/default.nix
+++ b/pkgs/development/python-modules/apsw/default.nix
@@ -5,12 +5,11 @@
 , sqlite
 , isPyPy
 , python
-, fetchpatch
 }:
 
 buildPythonPackage rec {
   pname = "apsw";
-  version = "3.39.2.1";
+  version = "3.39.3.0";
   format = "setuptools";
 
   disabled = isPyPy;
@@ -19,22 +18,13 @@ buildPythonPackage rec {
     owner = "rogerbinns";
     repo = "apsw";
     rev = "refs/tags/${version}";
-    hash = "sha256-W1uQFya/IQUBAPAjwdCJ1K5LVc4spcYj0dN2YP2vtN0=";
+    hash = "sha256-rUG6TXGdF+XaRTFn2luffYw+1EEChxtLgQx2Gn+7J6A=";
   };
 
   buildInputs = [
     sqlite
   ];
 
-  patches = [
-    # ongoing issue: https://github.com/rogerbinns/apsw/issues/363
-    # apsw needs to know the compile flags of sqlite to match features
-    (fetchpatch {
-      url = "https://github.com/rogerbinns/apsw/commit/e92f019ff785d8e52d381dc541d3f4f8236fb356.patch";
-      hash = "sha256-Zdy0ukfWkak9lTdU5WMNzWNp7uDROJgXLcfvQdfm2Oo=";
-    })
-  ];
-
   # Project uses custom test setup to exclude some tests by default, so using pytest
   # requires more maintenance
   # https://github.com/rogerbinns/apsw/issues/335
