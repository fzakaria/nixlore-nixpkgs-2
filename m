From: "Andrew Bueide" <andrew@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Apply suggestions from code review
Date: Sun, 27 Jun 2021 06:27:22 +0000
Message-ID: <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
In-Reply-To: <128279@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279/commits/ee97051a4dc3bd420a0504578d2caf432830f9c9
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/godot4/default.nix          | 14 ++++++--------
 pkgs/development/tools/godot4/export-templates.nix |  3 +--
 pkgs/development/tools/godot4/headless.nix         |  8 +++-----
 pkgs/development/tools/godot4/server.nix           | 10 +++-------
 4 files changed, 13 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/godot4/default.nix b/pkgs/development/tools/godot4/default.nix
index 659ae84143cd..bfb8c21dc7d5 100644
--- a/pkgs/development/tools/godot4/default.nix
+++ b/pkgs/development/tools/godot4/default.nix
@@ -44,20 +44,18 @@ in stdenv.mkDerivation rec {
   outputs = [ "out" "dev" "man" ];
 
   installPhase = ''
-    mkdir -p "$out/bin"
+    mkdir -p $out/bin $dev
     cp bin/godot.* $out/bin/godot
-
-    mkdir "$dev"
     cp -r modules/gdnative/include $dev
 
     mkdir -p "$man/share/man/man6"
     cp misc/dist/linux/godot.6 "$man/share/man/man6/"
 
-    mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
-    cp misc/dist/linux/org.godotengine.Godot.desktop "$out/share/applications/"
-    cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
-    cp icon.png "$out/share/icons/godot.png"
-    substituteInPlace "$out/share/applications/org.godotengine.Godot.desktop" \
+    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
+    cp misc/dist/linux/org.godotengine.Godot.desktop $out/share/applications/
+    cp icon.svg $out/share/icons/hicolor/scalable/apps/godot.svg
+    cp icon.png $out/share/icons/godot.png
+    substituteInPlace $out/share/applications/org.godotengine.Godot.desktop \
       --replace "Exec=godot" "Exec=$out/bin/godot"
   '';
 
diff --git a/pkgs/development/tools/godot4/export-templates.nix b/pkgs/development/tools/godot4/export-templates.nix
index bfcf3e3b3dca..2bd97b220916 100644
--- a/pkgs/development/tools/godot4/export-templates.nix
+++ b/pkgs/development/tools/godot4/export-templates.nix
@@ -11,7 +11,6 @@ godot.overrideAttrs (oldAttrs: rec {
     cp bin/godot.x11.opt.64 $out/share/godot/templates/${oldAttrs.version}.stable/linux_x11_64_release
   '';
   outputs = [ "out" ];
-  meta.description =
-    "Free and Open Source 2D and 3D game engine (export templates)";
+  meta.description = "Free and Open Source 2D and 3D game engine (export templates)";
   meta.maintainers = with lib.maintainers; [ twey jojosch ];
 })
diff --git a/pkgs/development/tools/godot4/headless.nix b/pkgs/development/tools/godot4/headless.nix
index a8d640eba1aa..50c95dbf4ac8 100644
--- a/pkgs/development/tools/godot4/headless.nix
+++ b/pkgs/development/tools/godot4/headless.nix
@@ -1,18 +1,16 @@
 { godot, lib }:
+
 godot.overrideAttrs (oldAttrs: rec {
   pname = "godot-headless";
   sconsFlags = "target=release_debug platform=server tools=yes";
   installPhase = ''
-    mkdir -p "$out/bin"
+    mkdir -p $out/bin $dev
     cp bin/godot_server.* $out/bin/godot-headless
-
-    mkdir "$dev"
     cp -r modules/gdnative/include $dev
 
     mkdir -p "$man/share/man/man6"
     cp misc/dist/linux/godot.6 "$man/share/man/man6/"
   '';
-  meta.description =
-    "Free and Open Source 2D and 3D game engine (headless build)";
+  meta.description = "Free and Open Source 2D and 3D game engine (headless build)";
   meta.maintainers = with lib.maintainers; [ twey yusdacra ];
 })
diff --git a/pkgs/development/tools/godot4/server.nix b/pkgs/development/tools/godot4/server.nix
index 4254dc746b66..d2db3d83b1a7 100644
--- a/pkgs/development/tools/godot4/server.nix
+++ b/pkgs/development/tools/godot4/server.nix
@@ -1,18 +1,14 @@
 { godot, lib }:
+
 godot.overrideAttrs (oldAttrs: rec {
   pname = "godot-server";
   sconsFlags = "target=release platform=server tools=no";
   installPhase = ''
-    mkdir -p "$out/bin"
+    mkdir -p $out/bin $dev
     cp bin/godot_server.* $out/bin/godot-server
-
-    mkdir "$dev"
     cp -r modules/gdnative/include $dev
-
-    mkdir -p "$man/share/man/man6"
     cp misc/dist/linux/godot.6 "$man/share/man/man6/"
   '';
-  meta.description =
-    "Free and Open Source 2D and 3D game engine (server build)";
+  meta.description = "Free and Open Source 2D and 3D game engine (server build)";
   meta.maintainers = with lib.maintainers; [ twey yusdacra ];
 })
