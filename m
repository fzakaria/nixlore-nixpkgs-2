From: "Shestakov, Aleksandr" <a.shestakov@itransition.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruby-modules gem-config: add exif
Date: Tue, 10 Nov 2020 21:39:46 +0000
Message-ID: <103349.patch.671dd83a29a6@nixpkgs.nixlore.dev>
In-Reply-To: <103349@nixpkgs.nixlore.dev>
References: <103349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103349/commits/671dd83a29a69aab6fd7f9ac133d115a35516435
X-GitHub-Login: maksar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 9ccc369429df..eb7c73e92560 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -25,7 +25,7 @@
 , cairo, re2, rake, gobject-introspection, gdk-pixbuf, zeromq, czmq, graphicsmagick, libcxx
 , file, libvirt, glib, vips, taglib, libopus, linux-pam, libidn, protobuf, fribidi, harfbuzz
 , bison, flex, pango, python3, patchelf, binutils, freetds, wrapGAppsHook, atk
-, bundler, libsass, libselinux ? null, libsepol ? null
+, bundler, libsass, libexif, libselinux ? null, libsepol ? null
 }@args:
 
 let
@@ -179,6 +179,11 @@ in
     buildInputs = [ openssl ];
   };
 
+  exif = attrs: {
+    buildFlags = [ "--with-exif-dir=${libexif}" ];
+    buildInputs = [ libexif ];
+  };
+
   ffi = attrs: {
     nativeBuildInputs = [ pkgconfig ];
     buildInputs = [ libffi ];
