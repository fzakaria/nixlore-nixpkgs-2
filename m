From: "polykernel" <81340136+polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fuzzel: refactor dependencies
Date: Sun, 08 Aug 2021 02:36:25 +0000
Message-ID: <133078.patch.1531e34bdfd6@nixpkgs.nixlore.dev>
In-Reply-To: <133078@nixpkgs.nixlore.dev>
References: <133078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133078/commits/1531e34bdfd607b7e2f7d990cd5be8c3d2461a3f
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Remove unnecessary dependencies, and add wayland-scanner for gluing
wayland protocol XML files.
* Added optional flags for cairo, png and svg support
respectively and specify build type.
---
 pkgs/applications/misc/fuzzel/default.nix | 32 +++++++++++++++++------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
index 32030d682403..666fdf35d6b1 100644
--- a/pkgs/applications/misc/fuzzel/default.nix
+++ b/pkgs/applications/misc/fuzzel/default.nix
@@ -4,19 +4,28 @@
 , pkg-config
 , meson
 , ninja
+, wayland-scanner
 , wayland
 , pixman
-, cairo
-, librsvg
 , wayland-protocols
-, wlroots
 , libxkbcommon
 , scdoc
-, git
 , tllist
 , fcft
+, enableCairo ? true
+, enablePNG ? true
+, enableSVG ? true
+# Optional dependencies
+, cairo
+, librsvg
+, libpng
 }:
 
+let
+  # Courtesy of sternenseemann and FRidh, commit c9a7fdfcfb420be8e0179214d0d91a34f5974c54
+  mesonFeatureFlag = opt: b: "-D${opt}=${if b then "enabled" else "disabled"}";
+in
+
 stdenv.mkDerivation rec {
   pname = "fuzzel";
   version = "1.6.1";
@@ -31,22 +40,29 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    wayland-scanner
     meson
     ninja
     scdoc
-    git
   ];
 
   buildInputs = [
     wayland
     pixman
-    cairo
-    librsvg
     wayland-protocols
-    wlroots
     libxkbcommon
     tllist
     fcft
+  ] ++ lib.optional enableCairo cairo
+    ++ lib.optional enablePNG libpng
+    ++ lib.optional enableSVG librsvg;
+
+  mesonBuildType = "release";
+
+  mesonFlags = [
+    (mesonFeatureFlag "enable-cairo" enableCairo)
+    (mesonFeatureFlag "enable-png" enablePNG)
+    (mesonFeatureFlag "enable-svg" enableSVG)
   ];
 
   meta = with lib; {
