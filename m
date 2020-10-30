From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libavif: move pixbuf loader to .gdkPixbufLoader
Date: Fri, 30 Oct 2020 21:41:53 +0000
Message-ID: <102189.patch.1cb61c654a74@nixpkgs.nixlore.dev>
In-Reply-To: <102189@nixpkgs.nixlore.dev>
References: <102189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102189/commits/1cb61c654a742a91d075e87e9bf2d855d49a97fa
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/libavif/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
index 46153ce516c9..f269ee1e6b98 100644
--- a/pkgs/development/libraries/libavif/default.nix
+++ b/pkgs/development/libraries/libavif/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   pname = "libavif";
   version = "0.8.1";
 
+  outputs = [ "out" "gdkPixbufLoader" ];
+
   src = fetchFromGitHub {
     owner = "AOMediaCodec";
     repo = pname;
@@ -23,7 +25,7 @@ stdenv.mkDerivation rec {
 
   # reco: encode libaom slowest but best, decode dav1d fastest
 
-  PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${placeholder "out"}/${gdk-pixbuf.moduleDir}";
+  PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${placeholder "gdkPixbufLoader"}/${gdk-pixbuf.moduleDir}";
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
@@ -48,8 +50,8 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = ''
-    mkdir -p $out/share/thumbnailers
-    cat ${./thumbnailer} | sed "s|@bindir@|${gdk-pixbuf}/bin|g" > $out/share/thumbnailers/libavif.thumbnailer
+    mkdir -p ${placeholder "gdkPixbufLoader"}/share/thumbnailers
+    substitute "${./thumbnailer}" "${placeholder "gdkPixbufLoader"}/share/thumbnailers/libavif.thumbnailer" --subst-var-by bindir "${gdk-pixbuf}/bin"
   '';
 
   meta = with stdenv.lib; {
