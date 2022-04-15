From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.nix-prefetch-github: 5.0.1 -> 5.1.2
Date: Fri, 15 Apr 2022 16:22:59 +0000
Message-ID: <168803.patch.96ea452f5cbb@nixpkgs.nixlore.dev>
In-Reply-To: <168803@nixpkgs.nixlore.dev>
References: <168803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168803/commits/96ea452f5cbb289e4df3920b0958bc5b6bea6d4e
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nix-prefetch-github/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
index 6df6f15c068b..7ef63348dfb3 100644
--- a/pkgs/development/python-modules/nix-prefetch-github/default.nix
+++ b/pkgs/development/python-modules/nix-prefetch-github/default.nix
@@ -2,12 +2,13 @@
 , lib
 , buildPythonPackage
 , git
+, which
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "nix-prefetch-github";
-  version = "5.0.1";
+  version = "5.1.2";
 
   disabled = pythonOlder "3.7";
 
@@ -15,10 +16,10 @@ buildPythonPackage rec {
     owner = "seppeljordan";
     repo = "nix-prefetch-github";
     rev = "v${version}";
-    sha256 = "DOmFfUCLJ+rnS4PznQaQrDrqjUU4DXmOrC9BspqKZVM=";
+    sha256 = "GHUH3Oog800qrdgXs5AEa4O6ovZ1LT0k3P4YwEHfwlY=";
   };
 
-  checkInputs = [ git ];
+  checkInputs = [ git which ];
 
   checkPhase = ''
     python -m unittest discover
