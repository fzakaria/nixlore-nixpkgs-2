From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnott: fix cross
Date: Sat, 22 Apr 2023 11:43:51 +0000
Message-ID: <227600.patch.407508a06d53@nixpkgs.nixlore.dev>
In-Reply-To: <227600@nixpkgs.nixlore.dev>
References: <227600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227600/commits/407508a06d53c5c945ed009a22b6f5ad5be87f5d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fnott/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index 311e532c1267..88ce5d712066 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -5,13 +5,14 @@
 , meson
 , ninja
 , scdoc
-, wayland-protocols
-, tllist
+, wayland-scanner
 , fontconfig
 , freetype
 , pixman
 , libpng
+, tllist
 , wayland
+, wayland-protocols
 , dbus
 , fcft
 }:
@@ -28,20 +29,24 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-cJ7XmnC4x8lhZ+JRqobeQxTTps4Oz95zYdlFtr3KC1A=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
   nativeBuildInputs = [
     pkg-config
     meson
     ninja
     scdoc
-    wayland-protocols
-    tllist
+    wayland-scanner
   ];
   buildInputs = [
     fontconfig
     freetype
     pixman
     libpng
+    tllist
     wayland
+    wayland-protocols
     dbus
     fcft
   ];
