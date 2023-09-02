From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cronopete: init at 4.15.1
Date: Sat, 02 Sep 2023 10:42:25 +0000
Message-ID: <252920.patch.71cc3f6cfaea@nixpkgs.nixlore.dev>
In-Reply-To: <252920@nixpkgs.nixlore.dev>
References: <252920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252920/commits/71cc3f6cfaead0e4b8588f4f3040931c8a493196
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/cronopete/default.nix       | 94 +++++++++++++++++++
 .../cronopete/fix-hardcoded-paths.patch       | 28 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 124 insertions(+)
 create mode 100644 pkgs/tools/backup/cronopete/default.nix
 create mode 100644 pkgs/tools/backup/cronopete/fix-hardcoded-paths.patch

diff --git a/pkgs/tools/backup/cronopete/default.nix b/pkgs/tools/backup/cronopete/default.nix
new file mode 100644
index 0000000000000..b6a50c7ce17c7
--- /dev/null
+++ b/pkgs/tools/backup/cronopete/default.nix
@@ -0,0 +1,94 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, cmake
+, meson
+, ninja
+, pkg-config
+
+, cairo
+, gdk-pixbuf
+, gobject-introspection
+, gtk3
+, libXdmcp
+, libXtst
+, libayatana-appindicator
+, libdatrie
+, libepoxy
+, libgee
+, libnotify
+, libselinux
+, libsepol
+, libthai
+, libxkbcommon
+, pango
+, pcre
+, pcre2
+, udisks2
+, util-linuxMinimal
+, rsync
+, vala
+, wrapGAppsHook
+, makeWrapper
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cronopete";
+  version = "4.15.1";
+
+  src = fetchFromGitLab {
+    owner = "rastersoft";
+    repo = "cronopete";
+    rev = finalAttrs.version;
+    hash = "sha256-vXvAkQPxwy9Dnt+IC7mdLJCFenCFIvhjbirY7WPSFKs=";
+  };
+
+  patches = [
+    ./fix-hardcoded-paths.patch
+  ];
+
+  buildInputs = [
+    cairo
+    gdk-pixbuf
+    gtk3
+    udisks2
+    gobject-introspection
+    libnotify
+    pango
+    libayatana-appindicator
+    libgee
+    pcre2
+    util-linuxMinimal # provides libmount
+    libselinux
+    libsepol
+    pcre
+    libthai
+    libdatrie
+    libXdmcp
+    libxkbcommon
+    libepoxy
+    libXtst
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    meson
+    ninja
+    pkg-config
+    vala
+    makeWrapper
+    wrapGAppsHook
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/cronopete --prefix PATH : ${lib.makeBinPath [rsync]}
+  '';
+
+  meta = with lib; {
+    description = "An Apple's TimeMachine clone for Linux";
+    homepage = "https://gitlab.com/rastersoft/cronopete";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ dit7ya ];
+    mainProgram = "cronopete";
+  };
+})
diff --git a/pkgs/tools/backup/cronopete/fix-hardcoded-paths.patch b/pkgs/tools/backup/cronopete/fix-hardcoded-paths.patch
new file mode 100644
index 0000000000000..e34898fc09132
--- /dev/null
+++ b/pkgs/tools/backup/cronopete/fix-hardcoded-paths.patch
@@ -0,0 +1,28 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ae90d4e..1f658fd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -56,10 +56,6 @@ set(MODULES_TO_CHECK ${MODULES_TO_CHECK} udisks2)
+ 
+ pkg_check_modules(DEPS REQUIRED ${MODULES_TO_CHECK})
+ 
+-if ( (NOT EXISTS "/usr/bin/rsync"))
+-	message(FATAL_ERROR "Can't find any of the files /usr/bin/rsync")
+-endif()
+-
+ find_program ( WHERE_gtk_update_icon_cache gtk-update-icon-cache )
+ if ( NOT WHERE_gtk_update_icon_cache )
+ 	find_program ( WHERE_gtk_update_icon_cache gtk-update-icon-cache.3.0 )
+diff --git a/data/CMakeLists.txt b/data/CMakeLists.txt
+index a73a639..b57bcee 100644
+--- a/data/CMakeLists.txt
++++ b/data/CMakeLists.txt
+@@ -6,7 +6,7 @@ install(PROGRAMS ${CMAKE_CURRENT_SOURCE_DIR}/cronopete_restore.sh DESTINATION ${
+ install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/cronopete_preferences.desktop DESTINATION ${CMAKE_INSTALL_DATAROOTDIR}/applications/ )
+ install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/cronopete_restore.desktop DESTINATION ${CMAKE_INSTALL_DATAROOTDIR}/applications/ )
+ if( NOT ( ${CMAKE_INSTALL_PREFIX} MATCHES "^/home/" ) )
+-	install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/cronopete.desktop DESTINATION /etc/xdg/autostart/ )
++	install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/cronopete.desktop DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications)
+ else()
+ 	MESSAGE(STATUS "[33mAutostart file data/cronopete.desktop will not be installed. You must create your own .desktop file and put it at ~/.config/autostart[39m")
+ endif()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17e0b7313e2a3..41b7ed94f16e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7163,6 +7163,8 @@ with pkgs;
 
   cron = callPackage ../tools/system/cron { };
 
+  cronopete = callPackage ../tools/backup/cronopete { };
+
   ctlptl = callPackage ../development/tools/ctlptl { };
 
   dumpnar = callPackage ../tools/archivers/dumpnar { };
