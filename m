From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pdfarranger: don't wrap twice
Date: Sat, 05 Dec 2020 14:04:51 +0000
Message-ID: <105977.patch.19b0f5099817@nixpkgs.nixlore.dev>
In-Reply-To: <105977@nixpkgs.nixlore.dev>
References: <105977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105977/commits/19b0f5099817bd79a2dc000a877b4f4b426c802c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfarranger/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pdfarranger/default.nix b/pkgs/applications/misc/pdfarranger/default.nix
index 8ac7e2d8394b..8c8413b2ce60 100644
--- a/pkgs/applications/misc/pdfarranger/default.nix
+++ b/pkgs/applications/misc/pdfarranger/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, lib
-, wrapGAppsHook, intltool, qpdf
+, wrapGAppsHook, intltool
 , python3Packages, gtk3, poppler_gi
 }:
 
@@ -22,7 +22,6 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = [
     gtk3 poppler_gi
-    qpdf
   ];
 
   propagatedBuildInputs = with python3Packages; [
@@ -34,6 +33,10 @@ python3Packages.buildPythonApplication rec {
 
   # incompatible with wrapGAppsHook
   strictDeps = false;
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   doCheck = false; # no tests
 
