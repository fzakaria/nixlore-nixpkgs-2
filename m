From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdk-pixbuf-xlib: fix the pkg-config file
Date: Fri, 12 Jun 2020 11:51:11 +0000
Message-ID: <90183.patch.f4f67e30535e@nixpkgs.nixlore.dev>
In-Reply-To: <90183@nixpkgs.nixlore.dev>
References: <90183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90183/commits/f4f67e30535e1c455a20d012216a92a265307755
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pkg-config file gdk-pixbuf-xlib-2.0.pc contains the line:

  Cflags:-I${includedir}/gdk-pixbuf-xlib-2.0

But the header files are installed at include/gdk-pixbuf-2.0. Notice
the missing xlib in the directory name.
---
 pkgs/development/libraries/gdk-pixbuf/xlib.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/gdk-pixbuf/xlib.nix b/pkgs/development/libraries/gdk-pixbuf/xlib.nix
index 53414d921288..2959f508b724 100644
--- a/pkgs/development/libraries/gdk-pixbuf/xlib.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/xlib.nix
@@ -42,6 +42,10 @@ stdenv.mkDerivation rec {
     "-Dgtk_doc=true"
   ];
 
+  postInstall = ''
+    substituteInPlace $out/lib/pkgconfig/gdk-pixbuf-xlib-2.0.pc --replace gdk-pixbuf-xlib-2.0 gdk-pixbuf-2.0
+  '';
+
   meta = with stdenv.lib; {
     description = "Deprecated API for integrating GdkPixbuf with Xlib data types";
     homepage = "https://gitlab.gnome.org/Archive/gdk-pixbuf-xlib";
