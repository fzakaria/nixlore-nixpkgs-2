From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.lxqt-archiver: add missing dependence libraries
Date: Tue, 06 Sep 2022 22:40:42 +0000
Message-ID: <190068.patch.e55b330b9d3a@nixpkgs.nixlore.dev>
In-Reply-To: <190068@nixpkgs.nixlore.dev>
References: <190068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190068/commits/e55b330b9d3a5b0b253b81877b6b03e0e179f384
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the error while loading shared libraries:
- libmenu-cache.so.3: cannot open shared object file: No such file or directory
- libexif.so.12: cannot open shared object file: No such file or directory
---
 pkgs/desktops/lxqt/lxqt-archiver/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/lxqt/lxqt-archiver/default.nix b/pkgs/desktops/lxqt/lxqt-archiver/default.nix
index fc33e5a683ec..d3ddb03b9271 100644
--- a/pkgs/desktops/lxqt/lxqt-archiver/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-archiver/default.nix
@@ -5,7 +5,9 @@
 , pkg-config
 , lxqt-build-tools
 , json-glib
+, libexif
 , libfm-qt
+, menu-cache
 , qtbase
 , qttools
 , qtx11extras
@@ -31,7 +33,9 @@ mkDerivation rec {
 
   buildInputs = [
     json-glib
+    libexif
     libfm-qt
+    menu-cache
     qtbase
     qttools
     qtx11extras
