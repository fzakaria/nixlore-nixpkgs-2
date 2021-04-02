From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: add possibility to add command Line arguments
Date: Fri, 02 Apr 2021 20:11:36 +0000
Message-ID: <118360.patch.c1e1b20d912f@nixpkgs.nixlore.dev>
In-Reply-To: <118360@nixpkgs.nixlore.dev>
References: <118360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118360/commits/c1e1b20d912f12a2a9860260fd038532a3e36cd2
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to run vscode under wayland when it is published
with electron 12. The arguments will be passt to electron and
further to chromium.
Based on https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks

Co-authored-by: Moritz Hedtke <Moritz.Hedtke@t-online.de>
---
 pkgs/applications/editors/vscode/generic.nix  | 2 ++
 pkgs/applications/editors/vscode/vscode.nix   | 3 ++-
 pkgs/applications/editors/vscode/vscodium.nix | 4 ++--
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 8924b669c4a8..31ea7d3597aa 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -13,6 +13,7 @@
 # Attributes inherit from specific versions
 , version, src, meta, sourceRoot
 , executableName, longName, shortName, pname, updateScript
+, commandLineArgs
 # sourceExecutableName is the name of the binary in the source archive, over
 # which we have no control
 , sourceExecutableName ? executableName
@@ -108,6 +109,7 @@ let
       gappsWrapperArgs+=(
         # Add gio to PATH so that moving files to the trash works when not using a desktop environment
         --prefix PATH : ${glib.bin}/bin
+        --add-flags ${lib.escapeShellArg (lib.escapeShellArg commandLineArgs)}
       )
     '';
 
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 082979605f7b..746c7a1957f3 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, callPackage, fetchurl, isInsiders ? false }:
+{ stdenv, lib, callPackage, fetchurl, isInsiders ? false, commandLineArgs ? "" }:
 
 let
   inherit (stdenv.hostPlatform) system;
@@ -22,6 +22,7 @@ let
   }.${system};
 in
   callPackage ./generic.nix rec {
+    inherit commandLineArgs;
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
     version = "1.62.3";
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 75ac5f160eae..364e7e50413f 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, callPackage, fetchurl, nixosTests }:
+{ lib, stdenv, callPackage, fetchurl, nixosTests, commandLineArgs ? "" }:
 
 let
   inherit (stdenv.hostPlatform) system;
@@ -27,7 +27,7 @@ let
   }.${system};
 in
   callPackage ./generic.nix rec {
-    inherit sourceRoot;
+    inherit sourceRoot commandLineArgs;
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
