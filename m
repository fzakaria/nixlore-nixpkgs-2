From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtgreet: init at unstable-2022-08-25
Date: Mon, 10 Oct 2022 13:38:27 +0000
Message-ID: <195371.patch.4984ee8bbbc8@nixpkgs.nixlore.dev>
In-Reply-To: <195371@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371/commits/4984ee8bbbc8aa71427ba0e083e9398008f13dca
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../greetd/qtgreet/default.nix                | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 pkgs/top-level/qt5-packages.nix               |  2 +
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/display-managers/greetd/qtgreet/default.nix

diff --git a/pkgs/applications/display-managers/greetd/qtgreet/default.nix b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
new file mode 100644
index 000000000000..c8d16cc0ca2e
--- /dev/null
+++ b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  lib,
+
+  fetchFromGitLab,
+
+  wrapQtAppsHook,
+  meson,
+  pkg-config,
+  cmake,
+  qttools,
+  ninja,
+
+  qtbase,
+  json_c,
+  wlroots,
+  wayqt,
+  wayland,
+  pixman
+}:
+
+stdenv.mkDerivation {
+  pname = "qtgreet";
+  version = "unstable-2022-01-24"; # Couldn't get 1.0.0 to build
+
+  src = fetchFromGitLab {
+    owner = "marcusbritanicus";
+    repo = "qtgreet";
+    rev = "04e0160ed40c0bb837a1cdae67d764e094dea859";
+    hash = "sha256-hY5lATF9yQCuGqrftUpZy0OdO+uRtM/Rm3GguU74Nb8=";
+  };
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    meson
+    pkg-config
+    cmake
+    qttools # lrelease
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    json_c
+    wlroots
+    wayqt
+    wayland
+    pixman
+  ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/marcusbritanicus/QtGreet";
+    description = "Qt based greeter for greetd, to be run under wayfire or similar wlr-based compositors";
+    maintainers = with maintainers; [ atemu ];
+    platforms = platforms.linux;
+    license = licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d2a4fd18dab..cdb49a4905b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28163,6 +28163,7 @@ with pkgs;
     dlm = callPackage ../applications/display-managers/greetd/dlm.nix { };
     greetd = callPackage ../applications/display-managers/greetd { };
     gtkgreet = callPackage ../applications/display-managers/greetd/gtkgreet.nix { };
+    qtgreet = libsForQt5.qtgreet;
     tuigreet = callPackage ../applications/display-managers/greetd/tuigreet.nix { };
     wlgreet = callPackage ../applications/display-managers/greetd/wlgreet.nix { };
   };
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index b8abfdb975fd..7ce501320d11 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -203,6 +203,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   qtforkawesome = callPackage ../development/libraries/qtforkawesome { };
 
+  qtgreet = callPackage ../applications/display-managers/greetd/qtgreet/default.nix { };
+
   qtutilities = callPackage ../development/libraries/qtutilities { };
 
   qtinstaller = callPackage ../development/libraries/qtinstaller { };
