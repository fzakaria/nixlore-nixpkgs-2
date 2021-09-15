From: "^x3ro" <git@x3ro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ksnip: Move dependencies from `nativeBuildInputs` to `buildInputs`
Date: Wed, 15 Sep 2021 21:52:17 +0000
Message-ID: <138064.patch.9ac0b8488797@nixpkgs.nixlore.dev>
In-Reply-To: <138064@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064/commits/9ac0b8488797bf2f0bc676337c494df2fb305588
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kColorPicker/default.nix    | 3 +++
 pkgs/development/libraries/kImageAnnotator/default.nix | 3 +++
 pkgs/tools/misc/ksnip/default.nix                      | 2 +-
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kColorPicker/default.nix b/pkgs/development/libraries/kColorPicker/default.nix
index 44ae276679ca..fac27084ac41 100644
--- a/pkgs/development/libraries/kColorPicker/default.nix
+++ b/pkgs/development/libraries/kColorPicker/default.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+  ];
+
+  buildInputs = [
     qtbase
   ];
 
diff --git a/pkgs/development/libraries/kImageAnnotator/default.nix b/pkgs/development/libraries/kImageAnnotator/default.nix
index 8daebeddefb3..70f852dd75b7 100644
--- a/pkgs/development/libraries/kImageAnnotator/default.nix
+++ b/pkgs/development/libraries/kImageAnnotator/default.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+  ];
+
+  buildInputs = [
     kColorPicker
     qtbase
     qtsvg
diff --git a/pkgs/tools/misc/ksnip/default.nix b/pkgs/tools/misc/ksnip/default.nix
index 0e08780e38db..89a27a207f01 100644
--- a/pkgs/tools/misc/ksnip/default.nix
+++ b/pkgs/tools/misc/ksnip/default.nix
@@ -26,13 +26,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
-    qttranslations
   ];
 
   buildInputs = [
     kColorPicker
     kImageAnnotator
     qtsvg
+    qttranslations
     qtx11extras
   ];
 
