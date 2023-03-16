From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-image-viewer: 5.9.4 -> 5.9.11
Date: Thu, 16 Mar 2023 03:27:21 +0000
Message-ID: <221424.patch.1a12eb4a33f7@nixpkgs.nixlore.dev>
In-Reply-To: <221424@nixpkgs.nixlore.dev>
References: <221424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221424/commits/1a12eb4a33f71eb3b957bbf7ee5bbc6c3c2f00d7
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/apps/deepin-image-viewer/default.nix       | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix b/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
index 0b51bc42b2c5..50ba4584c8b9 100644
--- a/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
@@ -2,6 +2,8 @@
 , lib
 , fetchFromGitHub
 , fetchpatch
+, qtbase
+, qtsvg
 , dtkwidget
 , qt5integration
 , qt5platform-plugins
@@ -14,18 +16,17 @@
 , wrapQtAppsHook
 , libraw
 , libexif
-, qtbase
 }:
 
 stdenv.mkDerivation rec {
   pname = "deepin-image-viewer";
-  version = "5.9.4";
+  version = "5.9.11";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-5A6K47NcMkvncZIF5CXeHYYZWEHQ4YDnPDQr2axCmaI=";
+    sha256 = "sha256-IkjAW4bqQLEWF2tgccYCVnQgcEp9DJoXrEx2HDC25gs=";
   };
 
   patches = [
@@ -55,6 +56,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    qtbase
+    qtsvg
     dtkwidget
     qt5platform-plugins
     gio-qt
@@ -64,6 +67,8 @@ stdenv.mkDerivation rec {
     libexif
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [ "-DVERSION=${version}" ];
 
   # qt5integration must be placed before qtsvg in QT_PLUGIN_PATH
