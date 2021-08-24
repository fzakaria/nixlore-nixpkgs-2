From: =?utf-8?q?No=C3=A9_Tarbouriech?= <78071629+noe-tarbouriech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Formatting fixes
Date: Tue, 24 Aug 2021 21:21:51 +0000
Message-ID: <135599.patch.21c18277ca3c@nixpkgs.nixlore.dev>
In-Reply-To: <135599@nixpkgs.nixlore.dev>
References: <135599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135599/commits/21c18277ca3c50b932d786f06a28381ca5b6bfff
X-GitHub-Login: noetarbouriech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/staruml/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
index 95c0547949c9..d930ce122d10 100644
--- a/pkgs/tools/misc/staruml/default.nix
+++ b/pkgs/tools/misc/staruml/default.nix
@@ -8,7 +8,7 @@
 , alsa-lib, at-spi2-core, cups }:
 
 let
-  LD_LIBRARY_PATH = lib.makeLibraryPath
+  LD_LIBRARY_PATH = lib.makeLibraryPath [
   [ glib gtk3 xorg.libXdamage
   xorg.libX11 xorg.libxcb xorg.libXcomposite
   xorg.libXcursor xorg.libXext xorg.libXfixes
@@ -17,7 +17,8 @@ let
   gdk-pixbuf pango cairo
   xorg.libXrandr expat libdrm
   mesa alsa-lib at-spi2-core
-  cups ];
+  cups
+  ];
 in
 stdenv.mkDerivation rec {
   version = "4.0.1";
@@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
     ln -s ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 $out/lib/
     ln -s ${lib.getLib systemd}/lib/libudev.so.1 $out/lib/libudev.so.0
 
-    ${patchelf}/bin/patchelf \
+    patchelf \
       --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       $out/bin/staruml
     wrapProgram $out/bin/staruml \
