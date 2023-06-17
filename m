From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpactor: 2023.01.21 -> 2023.06.17
Date: Sat, 17 Jun 2023 21:11:57 +0000
Message-ID: <238328.patch.51f348654fa7@nixpkgs.nixlore.dev>
In-Reply-To: <238328@nixpkgs.nixlore.dev>
References: <238328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238328/commits/51f348654fa7bd741227e99c5f66560c4b5ae949
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/phpactor/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
index b657b9d8a494..9ef68c5d5cd0 100644
--- a/pkgs/development/tools/phpactor/default.nix
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -1,20 +1,19 @@
 { lib, stdenvNoCC, fetchFromGitHub, php, phpPackages }:
 
 let
-  version = "2023.01.21";
+  version = "2023.06.17";
 
   src = fetchFromGitHub {
     owner = "phpactor";
     repo = "phpactor";
     rev = version;
-    hash = "sha256-jWZgBEaffjQ5wCStSEe+eIi7BJt6XAQFEjmq5wvW5V8=";
+    hash = "sha256-NI+CLXlflQ8zQ+0AbjhJFdV6Y2+JGy7XDj0RBJ4YRRg=";
   };
 
-  vendor = stdenvNoCC.mkDerivation rec {
+  vendor = stdenvNoCC.mkDerivation {
     pname = "phpactor-vendor";
     inherit src version;
 
-
     # See https://github.com/NixOS/nix/issues/6660
     dontPatchShebangs = true;
 
@@ -45,7 +44,7 @@ let
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-7R6nadWFv7A5Hv14D9egsTD/zcKK5uK9LQlHmwtbKdE=";
+    outputHash = "sha256-fjcfdNzQsVgRpksxybSIpdHz1BOLTlY49Cjeaw0Evl8=";
   };
 in
 stdenvNoCC.mkDerivation {
