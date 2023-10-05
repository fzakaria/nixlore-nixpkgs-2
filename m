From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] veyon: init at 4.9.6.1
Date: Thu, 05 Oct 2023 18:29:48 +0000
Message-ID: <259236.patch.f0bca89568b5@nixpkgs.nixlore.dev>
In-Reply-To: <259236@nixpkgs.nixlore.dev>
References: <259236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259236/commits/f0bca89568b5742de84275f4a4d13bab13e7cff8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veyon/fix-install-perms.patch | 10 ++
 pkgs/by-name/ve/veyon/package.nix             | 95 +++++++++++++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/ve/veyon/fix-install-perms.patch
 create mode 100644 pkgs/by-name/ve/veyon/package.nix

diff --git a/pkgs/by-name/ve/veyon/fix-install-perms.patch b/pkgs/by-name/ve/veyon/fix-install-perms.patch
new file mode 100644
index 000000000000..82ce0d6d2af1
--- /dev/null
+++ b/pkgs/by-name/ve/veyon/fix-install-perms.patch
@@ -0,0 +1,10 @@
+diff --git a/plugins/platform/linux/auth-helper/CMakeLists.txt b/plugins/platform/linux/auth-helper/CMakeLists.txt
+index 46840492c..d09b2d529 100644
+--- a/plugins/platform/linux/auth-helper/CMakeLists.txt
++++ b/plugins/platform/linux/auth-helper/CMakeLists.txt
+@@ -11,4 +11,4 @@ set_default_target_properties(veyon-auth-helper)
+ target_include_directories(veyon-auth-helper PRIVATE ${PAM_INCLUDE_DIR})
+ target_link_libraries(veyon-auth-helper PRIVATE ${PAM_LIBRARY} Qt${QT_MAJOR_VERSION}::Core)
+ 
+-install(TARGETS veyon-auth-helper RUNTIME DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE SETUID GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
++install(TARGETS veyon-auth-helper RUNTIME DESTINATION bin)
diff --git a/pkgs/by-name/ve/veyon/package.nix b/pkgs/by-name/ve/veyon/package.nix
new file mode 100644
index 000000000000..bb758a067ecb
--- /dev/null
+++ b/pkgs/by-name/ve/veyon/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  writeText,
+
+  cmake,
+  pkg-config,
+  qt6Packages,
+
+  lzo,
+  openldap,
+  cyrus_sasl,
+  pam,
+  procps,
+  libXtst,
+  libXrandr,
+  libXinerama,
+  libXdamage,
+  libXcursor,
+  libvncserver,
+  libfakekey,
+}:
+
+let
+  # Replace CONTRIBUTOR list with link to upstream
+  # This avoids generating contibutor list at build-time
+  contributors = writeText "CONTRIBUTORS" ''
+    https://github.com/veyon/veyon/contributors
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "veyon";
+  version = "4.9.6.1";
+
+  src = fetchFromGitHub {
+    owner = "veyon";
+    repo = "veyon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/s2t89lOeJPwhUEtXp5llFEdsUF6roa8xUZqehdl8mA=";
+    fetchSubmodules = true; # kldap, x11vnc and qthttpserver get built from source
+  };
+
+  patches = [ ./fix-install-perms.patch ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6Packages.qtbase
+    qt6Packages.qt5compat
+    qt6Packages.qttools
+    qt6Packages.qthttpserver
+    qt6Packages.qca
+
+    lzo
+    openldap
+    cyrus_sasl
+    pam
+    procps
+    libXtst
+    libXrandr
+    libXinerama
+    libXdamage
+    libXcursor
+    libvncserver
+    libfakekey
+  ];
+
+  cmakeFlags = [
+    # cmake's setup hook makes it so that this is absolute by default
+    # veyon's build steps only work if this is relative
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "SYSTEMD_SERVICE_INSTALL_DIR" "lib/systemd/system")
+    (lib.cmakeFeature "CONTRIBUTORS" "${contributors}")
+  ];
+
+  # Some executables need to access the other ones
+  qtWrapperArgs = [ "--prefix PATH : ${placeholder "out"}/bin" ];
+
+  meta = {
+    changelog = "https://github.com/veyon/veyon/releases/tag/v${finalAttrs.version}";
+    description = "A free and open source software for monitoring and controlling computers across multiple platforms";
+    homepage = "https://veyon.io";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "veyon-master";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.linux;
+  };
+})
