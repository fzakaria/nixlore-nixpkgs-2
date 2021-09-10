From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] emacsPackages.git-undo: 2019-10-13 -> 0.0.0+unstable=2019-12-21
Date: Fri, 10 Sep 2021 04:13:59 +0000
Message-ID: <137248.patch.50262b516fed@nixpkgs.nixlore.dev>
In-Reply-To: <137248@nixpkgs.nixlore.dev>
References: <137248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137248/commits/50262b516fedf123cfc5b39083c55943e7b3a4c0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/git-undo/default.nix | 20 ++++++++++++-------
 .../emacs/elisp-packages/manual-packages.nix  |  4 ++--
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/git-undo/default.nix b/pkgs/applications/editors/emacs/elisp-packages/git-undo/default.nix
index 1b4da6340dc2..b23d36209e61 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/git-undo/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/git-undo/default.nix
@@ -1,8 +1,12 @@
-{ stdenv, fetchFromGitHub, emacs, lib }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, emacs
+}:
 
 stdenv.mkDerivation {
   pname = "git-undo";
-  version = "2019-10-13";
+  version = "0.0.0+unstable=2019-12-21";
 
   src = fetchFromGitHub {
     owner = "jwiegley";
@@ -11,7 +15,9 @@ stdenv.mkDerivation {
     sha256 = "sha256-cVkK9EF6qQyVV3uVqnBEjF8e9nEx/8ixnM8PvxqCyYE=";
   };
 
-  buildInputs = [ emacs ];
+  buildInputs = [
+    emacs
+  ];
 
   buildPhase = ''
     runHook preBuild
@@ -26,11 +32,11 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = {
-    description = "Revert region to most recent Git-historical version";
+  meta = with lib; {
     homepage = "https://github.com/jwiegley/git-undo-el";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ leungbk ];
+    description = "Revert region to most recent Git-historical version";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ leungbk ];
     platforms = emacs.meta.platforms;
   };
 }
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 2fc45ef99215..352b84f7bf7c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -125,8 +125,6 @@
     };
   };
 
-  git-undo = callPackage ./git-undo { };
-
   haskell-unicode-input-method = let
     rev = "d8d168148c187ed19350bb7a1a190217c2915a63";
   in melpaBuild {
@@ -270,6 +268,8 @@
 
   font-lock-plus = callPackage ./font-lock-plus { };
 
+  git-undo = callPackage ./git-undo { };
+
   helm-words = callPackage ./helm-words { };
 
   isearch-plus = callPackage ./isearch-plus { };
