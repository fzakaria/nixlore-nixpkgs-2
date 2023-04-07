From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.chacha20poly1305-reuseable: 0.0.4 -> 0.2.2
Date: Fri, 07 Apr 2023 23:28:23 +0000
Message-ID: <225241.patch.89467c175129@nixpkgs.nixlore.dev>
In-Reply-To: <225241@nixpkgs.nixlore.dev>
References: <225241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225241/commits/89467c17512955ded5bd219a95fecb269ba51d04
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bdraco/chacha20poly1305-reuseable/blob/main/CHANGELOG.md
---
 .../chacha20poly1305-reuseable/default.nix             | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/chacha20poly1305-reuseable/default.nix b/pkgs/development/python-modules/chacha20poly1305-reuseable/default.nix
index f3558c80ceac..2179364b9222 100644
--- a/pkgs/development/python-modules/chacha20poly1305-reuseable/default.nix
+++ b/pkgs/development/python-modules/chacha20poly1305-reuseable/default.nix
@@ -3,8 +3,10 @@
 , fetchFromGitHub
 , pythonOlder
 
-# build
+# build-system
+, cython
 , poetry-core
+, setuptools
 
 # propagates
 , cryptography
@@ -15,7 +17,7 @@
 
 let
   pname = "chacha20poly1305-reuseable";
-  version = "0.0.4";
+  version = "0.2.2";
 in
 
 buildPythonPackage {
@@ -28,11 +30,13 @@ buildPythonPackage {
     owner = "bdraco";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-iOGDTQyiznjYblT/NfHxewIwEZsPnp7bdNVD1p9/H1M=";
+    hash = "sha256-vMc5fgFYS06m01WDLRyna3T1uuR+JinqM6huXAQ34rI=";
   };
 
   nativeBuildInputs = [
+    cython
     poetry-core
+    setuptools
   ];
 
   propagatedBuildInputs = [
