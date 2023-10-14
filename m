From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lomiri.history-service: Fix pkg-config
Date: Sat, 14 Oct 2023 10:33:48 +0000
Message-ID: <261031.patch.0eaae22d8440@nixpkgs.nixlore.dev>
In-Reply-To: <261031@nixpkgs.nixlore.dev>
References: <261031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261031/commits/0eaae22d8440d03e8c8ab6714de674c94dc17236
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/history-service/default.nix        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/services/history-service/default.nix b/pkgs/desktops/lomiri/services/history-service/default.nix
index b15bd17058bc..a13927e00885 100644
--- a/pkgs/desktops/lomiri/services/history-service/default.nix
+++ b/pkgs/desktops/lomiri/services/history-service/default.nix
@@ -11,7 +11,6 @@
 , gnome
 , libphonenumber
 , libqtdbustest
-, lomiri-api
 , pkg-config
 , protobuf
 , qtbase
@@ -92,6 +91,15 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace config.h.in \
       --replace '@CMAKE_INSTALL_PREFIX@/@HISTORY_PLUGIN_PATH@' '@HISTORY_PLUGIN_PATH@'
 
+    # Honour GNUInstallDirs
+    substituteInPlace src/CMakeLists.txt \
+      --replace 'INCLUDE_INSTALL_DIR include' 'INCLUDE_INSTALL_DIR ''${CMAKE_INSTALL_FULL_INCLUDEDIR}'
+
+    # Fix concatenations & variable references
+    substituteInPlace src/history-service.pc.in \
+      --replace 'LIB_INSTALL_DIR' 'CMAKE_INSTALL_FULL_LIBDIR' \
+      --replace "\''${CMAKE_INSTALL_PREFIX}/\''${" "\''${" \
+
   '' + (if finalAttrs.doCheck then ''
     # Tests launch these DBus services, fix paths related to them
 
