From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_090/100]_polkit:_0.119_=E2=86=92_0.120?=
Date: Fri, 05 Nov 2021 10:32:10 +0000
Message-ID: <144730.patch.54417ca86353@nixpkgs.nixlore.dev>
In-Reply-To: <144730@nixpkgs.nixlore.dev>
References: <144730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144730/commits/54417ca86353be6292c4198957eb0c467493211b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.freedesktop.org/archives/polkit-devel/2021-October/000608.html
---
 pkgs/development/libraries/polkit/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
index 2f0195f053c5..a0a612257be2 100644
--- a/pkgs/development/libraries/polkit/default.nix
+++ b/pkgs/development/libraries/polkit/default.nix
@@ -7,7 +7,7 @@
 , pam
 , perl
 , fetchpatch
-, intltool
+, gettext
 , spidermonkey_78
 , gobject-introspection
 , libxslt
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "polkit";
-  version = "0.119";
+  version = "0.120";
 
   outputs = [ "bin" "dev" "out" ]; # small man pages in $bin
 
   src = fetchurl {
     url = "https://www.freedesktop.org/software/${pname}/releases/${pname}-${version}.tar.gz";
-    sha256 = "0p0zzmr0kh3mpmqya4q27y4h9b920zp5ya0i8909ahp9hvdrymy8";
+    sha256 = "7npZmoUxF78nNUhyVxn6kvq9LxNpFcekkGzumFZ67gM=";
   };
 
   patches = [
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     glib
     gtk-doc
     pkg-config
-    intltool
+    gettext
     perl
 
     # man pages
