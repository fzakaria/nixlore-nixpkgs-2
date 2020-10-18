From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: init at 1.3.1
Date: Sun, 18 Oct 2020 17:25:17 +0000
Message-ID: <100912.c711311010@nixpkgs.nixlore.dev>
In-Reply-To: <100912@nixpkgs.nixlore.dev>
References: <100912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100912#issuecomment-711311010
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/applications/networking/instant-messengers/tangram/default.nix b/pkgs/applications/networking/instant-messengers/tangram/default.nix
index 0a87e68fd3a..3dcdd915e7e 100644
--- a/pkgs/applications/networking/instant-messengers/tangram/default.nix
+++ b/pkgs/applications/networking/instant-messengers/tangram/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    desktop-file-utils
     gdk-pixbuf
     gjs
     glib
@@ -28,6 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     appstream-glib
     gettext
+    desktop-file-utils
     gobject-introspection
     hicolor-icon-theme
     meson
@@ -44,10 +44,13 @@ stdenv.mkDerivation rec {
     patchShebangs build-aux/meson/postinstall.py
   '';
 
+  # Fixes https://github.com/NixOS/nixpkgs/issues/31168
   postFixup = ''
-    for file in "$out/share/Tangram"/*; do
+    for file in $out/bin/re.sonny.Tangram; do
       sed -e $"2iimports.package._findEffectiveEntryPointName = () => \'$(basename $file)\' " \
          -i $file
+
+      wrapGApp "$file"
      done
   '';
 

```
