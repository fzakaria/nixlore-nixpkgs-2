From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-weather: migrate to typescript 7
Date: Sun, 06 Sep 2026 14:04:14 +0000
Message-ID: <560560.patch.82f59abd521a@nixpkgs.nixlore.dev>
In-Reply-To: <560560@nixpkgs.nixlore.dev>
References: <560560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560560/commits/82f59abd521a90d76c8d5ec5d8ef6a55f87441dd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-weather/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-weather/package.nix b/pkgs/by-name/gn/gnome-weather/package.nix
index 8c53958f3e36..840750f6c5ce 100644
--- a/pkgs/by-name/gn/gnome-weather/package.nix
+++ b/pkgs/by-name/gn/gnome-weather/package.nix
@@ -17,7 +17,7 @@
   geoclue2,
   python3,
   gsettings-desktop-schemas,
-  typescript_5,
+  typescript_7,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,6 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-V951eGBfkfmrQAVRznc423UFvIj0KjPHDOenAWf9tRM=";
   };
 
+  patches = [
+    (fetchurl {
+      name = "hotfix-typescript6.patch";
+      url = "https://github.com/rxrbln/t2sde/raw/a647cfe05c5affe5067539a50e905b47e886abc9/package/gnome/gnome-weather/hotfix-typescript6.patch";
+      hash = "sha256-WKiSTWpPrgq2HwjODYXVMiZmi/e/wHYdKszH59O6XXs=";
+    })
+  ];
+
   nativeBuildInputs = [
     desktop-file-utils
     pkg-config
@@ -38,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     gobject-introspection
     gjs
-    typescript_5
+    typescript_7
   ];
 
   buildInputs = [
