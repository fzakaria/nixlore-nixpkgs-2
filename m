From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] qt6.qtModule: qmake -> cmake
Date: Sat, 16 Oct 2021 14:44:56 +0000
Message-ID: <141883.patch.be19f7daaa4e@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/be19f7daaa4e372d64aa9a7959de0805dfe20f28
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/6.2/default.nix | 4 ++--
 pkgs/development/libraries/qt-6/qtModule.nix    | 7 +++++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 52a4e8129157..802b6088f4f8 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -16,7 +16,7 @@ top-level attribute to `top-level/all-packages.nix`.
 
 { newScope
 , lib, stdenv, fetchurl, fetchgit, fetchpatch, fetchFromGitHub, makeSetupHook, makeWrapper
-, bison, cups, harfbuzz, libGL, perl
+, bison, cups, harfbuzz, libGL, perl, cmake
 , gstreamer, gst-plugins-base, gtk3, dconf
 , llvmPackages_5, darwin
 
@@ -153,7 +153,7 @@ let
   qtModule =
     import ../qtModule.nix
     {
-      inherit perl lib;
+      inherit perl lib cmake;
       # Use a variant of mkDerivation that does not include wrapQtApplications
       # to avoid cyclic dependencies between Qt modules.
       mkDerivation =
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 9f72bfa338b8..48590f9ff8a4 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -1,4 +1,4 @@
-{ lib, mkDerivation, perl }:
+{ lib, mkDerivation, perl, cmake }:
 
 let inherit (lib) licenses maintainers platforms; in
 
@@ -16,12 +16,15 @@ mkDerivation (args // {
   inherit pname version src;
   patches = args.patches or patches.${pname} or [];
 
-  nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl self.qmake ];
+  nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl cmake ];
   propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
 
   outputs = args.outputs or [ "out" "dev" ];
   setOutputFlags = args.setOutputFlags or false;
 
+  # set attributes for qt-6/hooks/qmake-hook.sh
+  inherit (self.qtbase) qtDocPrefix qtQmlPrefix qtPluginPrefix;
+
   preHook = ''
     . ${./hooks/move-qt-dev-tools.sh}
     . ${./hooks/fix-qt-builtin-paths.sh}
