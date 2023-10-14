From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lomiri.history-service: Disable flaky test
Date: Sat, 14 Oct 2023 10:33:50 +0000
Message-ID: <261031.patch.220209b3a9f6@nixpkgs.nixlore.dev>
In-Reply-To: <261031@nixpkgs.nixlore.dev>
References: <261031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261031/commits/220209b3a9f65517652cc4e218f546be76b52e36
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/services/history-service/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/history-service/default.nix b/pkgs/desktops/lomiri/services/history-service/default.nix
index ab790d7d7795..f86dd5d25883 100644
--- a/pkgs/desktops/lomiri/services/history-service/default.nix
+++ b/pkgs/desktops/lomiri/services/history-service/default.nix
@@ -104,8 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix concatenations & variable references
     substituteInPlace src/history-service.pc.in \
       --replace 'LIB_INSTALL_DIR' 'CMAKE_INSTALL_FULL_LIBDIR' \
-      --replace "\''${CMAKE_INSTALL_PREFIX}/\''${" "\''${" \
-
+      --replace "\''${CMAKE_INSTALL_PREFIX}/\''${" "\''${"
   '' + (if finalAttrs.finalPackage.doCheck then ''
     # Tests launch these DBus services, fix paths related to them
 
@@ -151,6 +150,11 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # Many deprecation warnings with Qt 5.15
     "-DENABLE_WERROR=OFF"
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (lib.concatStringsSep ";" [
+      # DaemonTest is flaky
+      # https://gitlab.com/ubports/development/core/history-service/-/issues/13
+      "-E" "^DaemonTest"
+    ]))
   ];
 
   preBuild = ''
