From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/47] deepin.deepin-anything: 5.0.1 -> 5.0.1-1
Date: Tue, 07 Jul 2020 19:36:09 +0000
Message-ID: <92625.patch.657afafeff82@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/657afafeff82e5e7b88f32cd79e2a4922ee637c9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-anything/default.nix        | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-anything/default.nix b/pkgs/desktops/deepin/deepin-anything/default.nix
index 5fa6c93951d0..73c8bcda440e 100644
--- a/pkgs/desktops/deepin/deepin-anything/default.nix
+++ b/pkgs/desktops/deepin/deepin-anything/default.nix
@@ -1,8 +1,7 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, fetchpatch
-, pkgconfig
+, pkg-config
 , qtbase
 , udisks2-qt5
 , utillinux
@@ -12,29 +11,19 @@
 
 mkDerivation rec {
   pname = "deepin-anything";
-  version = "5.0.1";
+  version = "5.0.1-1";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "1kvyffrii4b012f6ld1ih14qrn7gg5cxbdpbkac0wxb22hnz0azm";
+    sha256 = "023qw4npmlp5ydxp1dnkqmqblcqa6vb8f5891w9lwxslydmijjnj";
   };
 
-  patches = [
-    # fix compilation error and add support to kernel 5.6
-    # https://github.com/linuxdeepin/deepin-anything/pull/27
-    (fetchpatch {
-      name = "linux-5.6.patch";
-      url = "https://github.com/linuxdeepin/deepin-anything/commit/764b820c2bcd7248993349b32f91043fc58ee958.patch";
-      sha256 = "1ww4xllxc2s04px6fy8wp5cyw54xaz155ry30sqz21vl8awfr36h";
-    })
-  ];
-
   outputs = [ "out" "modsrc" ];
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     deepin.setupHook
   ];
 
@@ -63,6 +52,8 @@ mkDerivation rec {
       server/tool/com.deepin.anything.service \
       server/monitor/deepin-anything-monitor.service
     sed -e 's,/lib/systemd,$$PREFIX/lib/systemd,' -i server/monitor/src/src.pro server/tool/tool.pro
+
+    sed -i '/^QMAKE_PKGCONFIG_LIBDIR/i QMAKE_PKGCONFIG_PREFIX = $$PREFIX' server/lib/lib.pro
   '';
 
   postFixup = ''
