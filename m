From: "Josep Lluis Giralt D'Lacoste ( Pep )" <6720169+gilacost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Thu, 11 Aug 2022 14:55:40 +0000
Message-ID: <186108.patch.058ea6b7071f@nixpkgs.nixlore.dev>
In-Reply-To: <186108@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108/commits/058ea6b7071f9bdcdcf46fa3bea1f17bc1704b90
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/os-specific/darwin/yabai/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 9b837cb435ce..a164950d30a4 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -1,10 +1,5 @@
 { lib, stdenv, fetchFromGitHub, darwin, xxd }:
-let
-  replace = {
-    "aarch64-darwin" = "--replace '-arch x86_64' ''";
-    "x86_64-darwin" = "--replace '-arch arm64e' '' --replace '-arch arm64' ''";
-  }.${stdenv.system};
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "yabai";
   version = "4.0.1";
 
@@ -15,10 +10,14 @@ in stdenv.mkDerivation rec {
     sha256 = "10n67xwhifl0gij1hdqr00ncmkq2j7pa9m10p6ishqfmxy1wqp0z";
   };
 
-  prePatch = ''
+  postPatch = ''
     substituteInPlace Makefile \
-        --replace 'xcrun clang' clang \
-        ${replace}
+      --replace 'xcrun clang' clang \
+  '' + lib.optionalString (stdenv.system == "aarch64-darwin") ''
+      --replace "-arch x86_64" ""
+  '' + lib.optionalString (stdenv.system == "x86_64-darwin") ''
+    --replace "-arch arm64e" ""
+    --replace "-arch arm64" ""
   '';
 
   nativeBuildInputs = [ xxd ];
