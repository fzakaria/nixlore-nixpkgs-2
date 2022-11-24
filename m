From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] WIP add webp support
Date: Thu, 24 Nov 2022 15:24:15 +0000
Message-ID: <202692.patch.89f4b1c3a603@nixpkgs.nixlore.dev>
In-Reply-To: <202692@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692/commits/89f4b1c3a6030bf721f4a14e45d7f386e0d732c2
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/loupe/default.nix | 29 ++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
index 8cea8eef7ad4..320c753d4010 100644
--- a/pkgs/applications/graphics/loupe/default.nix
+++ b/pkgs/applications/graphics/loupe/default.nix
@@ -10,7 +10,12 @@
 , ninja
 , wrapGAppsHook4
 , libadwaita
+, gnome
+, webp-pixbuf-loader
+, gdk-pixbuf
 , libgweather
+, librsvg
+, shared-mime-info
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,9 +53,33 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libadwaita
+    gdk-pixbuf
     libgweather
+    librsvg
+    shared-mime-info
   ];
 
+  # based on eog
+  postInstall = ''
+    # Pull in WebP support
+    # In postInstall to run before gappsWrapperArgsHook.
+    export GDK_PIXBUF_MODULE_FILE="${gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+      extraLoaders = [
+        librsvg
+        webp-pixbuf-loader
+      ];
+    }}"
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # Thumbnailers
+      --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
+      --prefix XDG_DATA_DIRS : "${librsvg}/share"
+      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+    )
+  '';
+
   doCheck = true;
 
   meta = with lib; {
