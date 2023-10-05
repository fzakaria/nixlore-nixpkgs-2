From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP
Date: Thu, 05 Oct 2023 18:29:50 +0000
Message-ID: <259236.patch.03dd5ac82a6c@nixpkgs.nixlore.dev>
In-Reply-To: <259236@nixpkgs.nixlore.dev>
References: <259236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259236/commits/03dd5ac82a6cd8263e0512b8262504ac8c79d68d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/veyon.nix   | 16 +++++++++++
 pkgs/by-name/ve/veyon/fix-install-perms.patch | 10 -------
 .../ve/veyon/install-disable-setuid.patch     | 21 +++++++++++++++
 pkgs/by-name/ve/veyon/package.nix             | 27 ++++++++-----------
 4 files changed, 48 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/ve/veyon/fix-install-perms.patch
 create mode 100644 pkgs/by-name/ve/veyon/install-disable-setuid.patch

diff --git a/nixos/modules/services/networking/veyon.nix b/nixos/modules/services/networking/veyon.nix
index 2608e2a0abd5..797e102edf18 100644
--- a/nixos/modules/services/networking/veyon.nix
+++ b/nixos/modules/services/networking/veyon.nix
@@ -21,6 +21,22 @@ in
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
     systemd.services.veyon.wantedBy = [ "multi-user.target" ];
+
+    security.wrappers = {
+      "veyon-auth-helper" = {
+        source = "${cfg.package}/bin/veyon-auth-helper";
+        owner = "root";
+        group = "root";
+        setuid = true;
+      };
+      "veyon-input-helper" = {
+        source = "${cfg.package}/bin/veyon-input-helper";
+        owner = "root";
+        group = "root";
+        setuid = true;
+      };
+    };
+
   };
 
   meta.maintainers = pkgs.veyon.meta.maintainers;
diff --git a/pkgs/by-name/ve/veyon/fix-install-perms.patch b/pkgs/by-name/ve/veyon/fix-install-perms.patch
deleted file mode 100644
index 82ce0d6d2af1..000000000000
--- a/pkgs/by-name/ve/veyon/fix-install-perms.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/plugins/platform/linux/auth-helper/CMakeLists.txt b/plugins/platform/linux/auth-helper/CMakeLists.txt
-index 46840492c..d09b2d529 100644
---- a/plugins/platform/linux/auth-helper/CMakeLists.txt
-+++ b/plugins/platform/linux/auth-helper/CMakeLists.txt
-@@ -11,4 +11,4 @@ set_default_target_properties(veyon-auth-helper)
- target_include_directories(veyon-auth-helper PRIVATE ${PAM_INCLUDE_DIR})
- target_link_libraries(veyon-auth-helper PRIVATE ${PAM_LIBRARY} Qt${QT_MAJOR_VERSION}::Core)
- 
--install(TARGETS veyon-auth-helper RUNTIME DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE SETUID GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
-+install(TARGETS veyon-auth-helper RUNTIME DESTINATION bin)
diff --git a/pkgs/by-name/ve/veyon/install-disable-setuid.patch b/pkgs/by-name/ve/veyon/install-disable-setuid.patch
new file mode 100644
index 000000000000..02f1145e427d
--- /dev/null
+++ b/pkgs/by-name/ve/veyon/install-disable-setuid.patch
@@ -0,0 +1,21 @@
+diff --git a/plugins/platform/linux/auth-helper/CMakeLists.txt b/plugins/platform/linux/auth-helper/CMakeLists.txt
+index c18b71a..59d8a67 100644
+--- a/plugins/platform/linux/auth-helper/CMakeLists.txt
++++ b/plugins/platform/linux/auth-helper/CMakeLists.txt
+@@ -7,4 +7,4 @@ set_default_target_properties(veyon-auth-helper)
+ target_include_directories(veyon-auth-helper PRIVATE ${PAM_INCLUDE_DIR})
+ target_link_libraries(veyon-auth-helper PRIVATE veyon-core ${PAM_LIBRARY})
+ 
+-install(TARGETS veyon-auth-helper RUNTIME DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE SETUID GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
++install(TARGETS veyon-auth-helper RUNTIME DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+diff --git a/plugins/platform/linux/input-helper/CMakeLists.txt b/plugins/platform/linux/input-helper/CMakeLists.txt
+index be7cda0..be0892a 100644
+--- a/plugins/platform/linux/input-helper/CMakeLists.txt
++++ b/plugins/platform/linux/input-helper/CMakeLists.txt
+@@ -8,5 +8,5 @@ set_target_properties(veyon-input-helper PROPERTIES
+ )
+ 
+ install(TARGETS veyon-input-helper RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
+-	PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE SETUID
++	PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE
+ 	GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
diff --git a/pkgs/by-name/ve/veyon/package.nix b/pkgs/by-name/ve/veyon/package.nix
index bb758a067ecb..7b4ad44715b7 100644
--- a/pkgs/by-name/ve/veyon/package.nix
+++ b/pkgs/by-name/ve/veyon/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  writeText,
 
   cmake,
   pkg-config,
@@ -20,29 +19,28 @@
   libXcursor,
   libvncserver,
   libfakekey,
+  pipewire,
 }:
 
-let
-  # Replace CONTRIBUTOR list with link to upstream
-  # This avoids generating contibutor list at build-time
-  contributors = writeText "CONTRIBUTORS" ''
-    https://github.com/veyon/veyon/contributors
-  '';
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "veyon";
-  version = "4.9.6.1";
+  version = "4.11.3";
 
   src = fetchFromGitHub {
     owner = "veyon";
     repo = "veyon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/s2t89lOeJPwhUEtXp5llFEdsUF6roa8xUZqehdl8mA=";
+    hash = "sha256-k2/QOehw1wvt5auoyDV5TsiXaMZDOcCB7oDUrBUNM6M=";
     fetchSubmodules = true; # kldap, x11vnc and qthttpserver get built from source
   };
 
-  patches = [ ./fix-install-perms.patch ];
+  patches = [
+    # we are not allowed to set suid during the build
+    # the NixOS module provides veyon-auth-helper and veyon-input-helper with suid as a security wrapper
+    ./install-disable-setuid.patch
+  ];
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -70,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXcursor
     libvncserver
     libfakekey
+    pipewire
   ];
 
   cmakeFlags = [
@@ -77,15 +76,11 @@ stdenv.mkDerivation (finalAttrs: {
     # veyon's build steps only work if this is relative
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "SYSTEMD_SERVICE_INSTALL_DIR" "lib/systemd/system")
-    (lib.cmakeFeature "CONTRIBUTORS" "${contributors}")
   ];
 
-  # Some executables need to access the other ones
-  qtWrapperArgs = [ "--prefix PATH : ${placeholder "out"}/bin" ];
-
   meta = {
     changelog = "https://github.com/veyon/veyon/releases/tag/v${finalAttrs.version}";
-    description = "A free and open source software for monitoring and controlling computers across multiple platforms";
+    description = "Cross-platform computer monitoring and classroom management software";
     homepage = "https://veyon.io";
     license = lib.licenses.gpl2Only;
     mainProgram = "veyon-master";
