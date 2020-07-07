From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/47] deepin.deepin-menu: 3.4.8 -> 5.0.1
Date: Tue, 07 Jul 2020 19:35:53 +0000
Message-ID: <92625.patch.e2601df0ac43@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/e2601df0ac438277b7a526f9f85253f67f7393f1
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/deepin-menu/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-menu/default.nix b/pkgs/desktops/deepin/deepin-menu/default.nix
index 983fe4e1c4d5..5caa7d474335 100644
--- a/pkgs/desktops/deepin/deepin-menu/default.nix
+++ b/pkgs/desktops/deepin/deepin-menu/default.nix
@@ -1,35 +1,41 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , qmake
 , dtkcore
+, dtkgui
 , dtkwidget
 , qt5integration
+, qtmultimedia
+, qtx11extras
 , deepin
 }:
 
 mkDerivation rec {
   pname = "deepin-menu";
-  version = "3.4.8";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "09i0ybllymlj7s46pxma5py6x8nknfja4gxn5gj9kpf2c37qsqjc";
+    sha256 = "0fqby41s0jph31g1hhq7v006k37z9q3q2xnd8aiy0rkriph7z5xd";
   };
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     qmake
     deepin.setupHook
   ];
 
   buildInputs = [
     dtkcore
+    dtkgui
     dtkwidget
     qt5integration
+    qtmultimedia
+    qtx11extras
   ];
 
   postPatch = ''
@@ -40,8 +46,6 @@ mkDerivation rec {
       deepin-menu.pro
   '';
 
-  enableParallelBuilding = true;
-
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
   meta = with stdenv.lib; {
