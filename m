From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plano-theme: 3.34-2 -> 3.36-1
Date: Sun, 24 May 2020 17:07:15 +0000
Message-ID: <88792.patch.76d707ff2175@nixpkgs.nixlore.dev>
In-Reply-To: <88792@nixpkgs.nixlore.dev>
References: <88792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88792/commits/76d707ff217542415b388aad42eab2acdc458776
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to version 3.36-1
- Build with meson
---
 pkgs/data/themes/plano/default.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/data/themes/plano/default.nix b/pkgs/data/themes/plano/default.nix
index 6c0d3a13529c..7ac245b920f2 100644
--- a/pkgs/data/themes/plano/default.nix
+++ b/pkgs/data/themes/plano/default.nix
@@ -1,22 +1,31 @@
 { stdenv
 , fetchFromGitHub
+, meson
+, ninja
 , gdk-pixbuf
 , gtk_engines
 , gtk-engine-murrine
 , librsvg
+, sassc
 }:
 
 stdenv.mkDerivation rec {
   pname = "plano-theme";
-  version = "3.34-2";
+  version = "3.36-1";
 
   src = fetchFromGitHub {
     owner = "lassekongo83";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0spbyvzb47vyfhcn3gr0z1gdb5xrprynm6442y1z32znai2bgpnd";
+    sha256 = "1rngn5a7hwjqpznbg5kvgs237d2q1anywg37k1cz153ipa96snrv";
   };
 
+  nativeBuildInputs = [
+    meson
+    ninja
+    sassc
+  ];
+
   buildInputs = [
     gdk-pixbuf
     gtk_engines
@@ -27,14 +36,6 @@ stdenv.mkDerivation rec {
     gtk-engine-murrine
   ];
 
-  dontBuild = true;
-
-  installPhase = ''
-    install -dm 755 $out/share/themes/Plano
-    cp -a * $out/share/themes/Plano/
-    rm $out/share/themes/Plano/{LICENSE,README.md}
-  '';
-
   meta = with stdenv.lib; {
     description = "Flat theme for GNOME and Xfce";
     homepage = "https://github.com/lassekongo83/plano-theme";
