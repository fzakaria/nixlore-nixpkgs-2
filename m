From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtbase: add bashNonInteractive for script shebangs
Date: Sun, 13 Dec 2026 20:35:24 +0000
Message-ID: <602010.patch.fd7a720f4d21@nixpkgs.nixlore.dev>
In-Reply-To: <602010@nixpkgs.nixlore.dev>
References: <602010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602010/commits/fd7a720f4d210375a6d22b188d87a612a266dbd3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtbase/default.nix | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 8cc080e92687..5b4fd650fd78 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -3,6 +3,7 @@
   lib,
   src,
   version,
+  bashNonInteractive,
   bison,
   flex,
   gperf,
@@ -176,15 +177,17 @@ stdenv.mkDerivation {
     wayland-scanner
   ];
 
-  buildInputs =
-    lib.optionals (lib.meta.availableOn stdenv.hostPlatform at-spi2-core) [
-      at-spi2-core
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (darwinVersionInputs ++ [ moltenvk ])
-    ++ lib.optional withGtk3 gtk3
-    ++ lib.optional withLibinput libinput
-    ++ lib.optional (libmysqlclient != null && !stdenv.hostPlatform.isMinGW) libmysqlclient
-    ++ lib.optional (libpq != null && lib.meta.availableOn stdenv.hostPlatform libpq) libpq;
+  buildInputs = [
+    bashNonInteractive # Shebangs of bin/qt-cmake, bin/qt-cmake-create, bin/qt-configure-module and libexec/qt-cmake-*
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform at-spi2-core) [
+    at-spi2-core
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin (darwinVersionInputs ++ [ moltenvk ])
+  ++ lib.optional withGtk3 gtk3
+  ++ lib.optional withLibinput libinput
+  ++ lib.optional (libmysqlclient != null && !stdenv.hostPlatform.isMinGW) libmysqlclient
+  ++ lib.optional (libpq != null && lib.meta.availableOn stdenv.hostPlatform libpq) libpq;
 
   nativeBuildInputs = [
     bison
