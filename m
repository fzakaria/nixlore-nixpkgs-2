From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] planify: renamed from elementary-planner
Date: Sat, 24 Jun 2023 02:41:27 +0000
Message-ID: <239505.patch.b721d2721487@nixpkgs.nixlore.dev>
In-Reply-To: <239505@nixpkgs.nixlore.dev>
References: <239505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239505/commits/b721d2721487613940b2ac1f676360ba65d6dc2f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A throw is used instead of alias because this corresponds to a very
breaking upstream change and I don't see automatic data migration
right now.
---
 .../office/elementary-planner/default.nix     | 78 -------------------
 pkgs/applications/office/planify/default.nix  | 78 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 +-
 4 files changed, 81 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/office/elementary-planner/default.nix
 create mode 100644 pkgs/applications/office/planify/default.nix

diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
deleted file mode 100644
index e46e1e3b7d5f..000000000000
--- a/pkgs/applications/office/elementary-planner/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, desktop-file-utils
-, meson
-, ninja
-, pkg-config
-, python3
-, vala
-, wrapGAppsHook4
-, evolution-data-server
-, glib
-, glib-networking
-, gtk4
-, json-glib
-, libadwaita
-, libgee
-, libical
-, pantheon
-, sqlite
-, webkitgtk_6_0
-}:
-
-stdenv.mkDerivation rec {
-  pname = "elementary-planner";
-  version = "unstable-2023-04-20";
-
-  src = fetchFromGitHub {
-    owner = "alainm23";
-    repo = "planner";
-    rev = "97c0f1c30d087e2ac459241bfdb9b606a12a77ce";
-    sha256 = "sha256-W4Hfa9zgKpGKfd7QSTLF2FT0vSJ5mQMV+W9WWltZlL4=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    evolution-data-server
-    glib
-    glib-networking
-    gtk4
-    json-glib
-    libadwaita
-    libgee
-    libical
-    pantheon.granite7
-    sqlite
-    webkitgtk_6_0
-  ];
-
-  mesonFlags = [
-    "-Dproduction=true"
-  ];
-
-  postPatch = ''
-    chmod +x build-aux/meson/post_install.py
-    patchShebangs build-aux/meson/post_install.py
-    substituteInPlace build-aux/meson/post_install.py \
-      --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
-  '';
-
-  meta = with lib; {
-    description = "Task manager with Todoist support designed for GNU/Linux";
-    homepage = "https://useplanner.com";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dtzWill ] ++ teams.pantheon.members;
-    platforms = platforms.linux;
-    mainProgram = "com.github.alainm23.task-planner";
-  };
-}
diff --git a/pkgs/applications/office/planify/default.nix b/pkgs/applications/office/planify/default.nix
new file mode 100644
index 000000000000..3bcbe7819944
--- /dev/null
+++ b/pkgs/applications/office/planify/default.nix
@@ -0,0 +1,78 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, desktop-file-utils
+, meson
+, ninja
+, pkg-config
+, python3
+, vala
+, wrapGAppsHook4
+, evolution-data-server
+, glib
+, glib-networking
+, gtk4
+, json-glib
+, libadwaita
+, libgee
+, libical
+, pantheon
+, sqlite
+, webkitgtk_6_0
+}:
+
+stdenv.mkDerivation rec {
+  pname = "planify";
+  version = "unstable-2023-04-20";
+
+  src = fetchFromGitHub {
+    owner = "alainm23";
+    repo = "planify";
+    rev = "97c0f1c30d087e2ac459241bfdb9b606a12a77ce";
+    sha256 = "sha256-W4Hfa9zgKpGKfd7QSTLF2FT0vSJ5mQMV+W9WWltZlL4=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    evolution-data-server
+    glib
+    glib-networking
+    gtk4
+    json-glib
+    libadwaita
+    libgee
+    libical
+    pantheon.granite7
+    sqlite
+    webkitgtk_6_0
+  ];
+
+  mesonFlags = [
+    "-Dproduction=true"
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson/post_install.py
+    patchShebangs build-aux/meson/post_install.py
+    substituteInPlace build-aux/meson/post_install.py \
+      --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
+  '';
+
+  meta = with lib; {
+    description = "Task manager with Todoist support designed for GNU/Linux";
+    homepage = "https://github.com/alainm23/planify";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dtzWill ] ++ teams.pantheon.members;
+    platforms = platforms.linux;
+    mainProgram = "com.github.alainm23.task-planner";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6527b83e63b6..a631fbdfde5f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -445,6 +445,7 @@ mapAliases ({
   electron_8 = throw "electron_8 has been removed in favor of newer versions"; # added 2022-02-08
 
   electrum-dash = throw "electrum-dash has been removed from nixpkgs as the project is abandoned"; # Added 2022-01-01
+  elementary-planner = throw "elementary-planner has been renamed to planify"; # Added 2023-06-24
 
   elixir_ls = elixir-ls; # Added 2023-03-20
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587345e59742..f455470fdff9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30381,8 +30381,6 @@ with pkgs;
 
   electrum-ltc = libsForQt5.callPackage ../applications/misc/electrum/ltc.nix { };
 
-  elementary-planner = callPackage ../applications/office/elementary-planner { };
-
   elf-dissector = libsForQt5.callPackage ../applications/misc/elf-dissector {
     libdwarf = libdwarf_20210528;
   };
@@ -33153,6 +33151,8 @@ with pkgs;
 
   pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { };
 
+  planify = callPackage ../applications/office/planify { };
+
   plank = callPackage ../applications/misc/plank { };
 
   playonlinux = callPackage ../applications/misc/playonlinux
