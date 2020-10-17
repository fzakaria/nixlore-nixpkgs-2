From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtscreen: fix qt error
Date: Sat, 17 Oct 2020 19:40:15 +0000
Message-ID: <100868.patch.e44f7fb695b0@nixpkgs.nixlore.dev>
In-Reply-To: <100868@nixpkgs.nixlore.dev>
References: <100868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100868/commits/e44f7fb695b06dab7be4f5d1138a3ff6df9d0610
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/virtscreen/default.nix | 20 ++++++++++++++++++--
 pkgs/top-level/all-packages.nix         |  2 +-
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/virtscreen/default.nix b/pkgs/tools/admin/virtscreen/default.nix
index 3c5fb64f7224..3e5f043f0f38 100644
--- a/pkgs/tools/admin/virtscreen/default.nix
+++ b/pkgs/tools/admin/virtscreen/default.nix
@@ -1,4 +1,13 @@
-{ stdenv, fetchFromGitHub, python3Packages, x11vnc, xrandr, libGL }:
+{
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  x11vnc,
+  xrandr,
+  libGL,
+  wrapQtAppsHook,
+  full
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "virtscreen";
@@ -18,10 +27,17 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     netifaces
-    pyqt5
     quamash
     x11vnc
     xrandr
+    full
+  ];
+
+  nativeBuildInputs = [ wrapQtAppsHook ];
+  dontWrapQtApps = true;
+
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
   ];
 
   postPatch = let
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83b1eae27bb5..3143d4a7c5dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23948,7 +23948,7 @@ in
 
   virtinst = callPackage ../applications/virtualization/virtinst {};
 
-  virtscreen = callPackage ../tools/admin/virtscreen {};
+  virtscreen = libsForQt514.callPackage ../tools/admin/virtscreen {};
 
   virtual-ans = callPackage ../applications/audio/virtual-ans {};
 
