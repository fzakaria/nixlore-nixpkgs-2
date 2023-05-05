From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] qt5.qtwayland: fix cross compilation
Date: Fri, 05 May 2023 19:10:26 +0000
Message-ID: <230171.patch.3269871ab02c@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/3269871ab02ccb7fd9905465cf2e447f0da13b7a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qt-5/modules/qtwayland.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
index edb15b0b48b1..ff8311caebf2 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
@@ -1,11 +1,17 @@
-{ qtModule, qtbase, qtquickcontrols, wayland, pkg-config }:
+{ lib
+, stdenv
+, qtModule, qtbase, qtquickcontrols, wayland, pkg-config, fetchpatch
+, buildPackages }:
 
 qtModule {
   pname = "qtwayland";
   qtInputs = [ qtbase qtquickcontrols ];
   buildInputs = [ wayland ];
-  nativeBuildInputs = [ pkg-config ];
-  outputs = [ "out" "dev" "bin" ];
+  nativeBuildInputs = [
+    pkg-config
+    buildPackages.wayland   # for wayland-scanner
+  ];
+  outputs = [ "out" "dev" ] ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ "bin" ];
   patches = [
     # NixOS-specific, ensure that app_id is correctly determined for
     # wrapped executables from `wrapQtAppsHook` (see comment in patch for further
