From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pkgs/pkgs-lib: remove unused bindings
Date: Thu, 09 Dec 2021 17:47:01 +0000
Message-ID: <149892.patch.6f7a1135883f@nixpkgs.nixlore.dev>
In-Reply-To: <149892@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892/commits/6f7a1135883f59876b08f5402eedfe092373d549
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix       | 2 +-
 pkgs/pkgs-lib/tests/default.nix | 4 +---
 pkgs/pkgs-lib/tests/formats.nix | 2 +-
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 495a7094f9b4..6ba5539e79f6 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -124,7 +124,7 @@ rec {
         transformedValue =
           if listToValue != null
           then
-            lib.mapAttrs (section: lib.mapAttrs (key: val:
+            lib.mapAttrs (_section: lib.mapAttrs (_key: val:
               if lib.isList val then listToValue val else val
             )) value
           else value;
diff --git a/pkgs/pkgs-lib/tests/default.nix b/pkgs/pkgs-lib/tests/default.nix
index f3549ea9b0f2..92e3279d0e09 100644
--- a/pkgs/pkgs-lib/tests/default.nix
+++ b/pkgs/pkgs-lib/tests/default.nix
@@ -1,7 +1,5 @@
 # Call nix-build on this file to run all tests in this directory
 { pkgs ? import ../../.. {} }:
-let
-  formats = import ./formats.nix { inherit pkgs; };
-in pkgs.linkFarm "nixpkgs-pkgs-lib-tests" [
+pkgs.linkFarm "nixpkgs-pkgs-lib-tests" [
   { name = "formats"; path = import ./formats.nix { inherit pkgs; }; }
 ]
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 2bc4e407fe75..b0e78eeb85de 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -24,7 +24,7 @@ let
     fi
   '';
 
-  runBuildTests = tests: pkgs.linkFarm "nixpkgs-pkgs-lib-format-tests" (mapAttrsToList (name: value: { inherit name; path = runBuildTest name value; }) (filterAttrs (name: value: value != null) tests));
+  runBuildTests = tests: pkgs.linkFarm "nixpkgs-pkgs-lib-format-tests" (mapAttrsToList (name: value: { inherit name; path = runBuildTest name value; }) (filterAttrs (_name: value: value != null) tests));
 
 in runBuildTests {
 
