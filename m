From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juk: init at 22.08.1 DRAFT
Date: Sun, 18 Sep 2022 18:16:23 +0000
Message-ID: <191831.patch.b09605423913@nixpkgs.nixlore.dev>
In-Reply-To: <191831@nixpkgs.nixlore.dev>
References: <191831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191831/commits/b0960542391388c48714f71f3fdba69a5d94400d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/juk/default.nix | 72 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/audio/juk/default.nix

diff --git a/pkgs/applications/audio/juk/default.nix b/pkgs/applications/audio/juk/default.nix
new file mode 100644
index 000000000000..aed82427fd64
--- /dev/null
+++ b/pkgs/applications/audio/juk/default.nix
@@ -0,0 +1,72 @@
+/*
+
+nixpkgs $ nix-build . -A pkgs.juk
+
+FIXME playing music does not work
+  WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
+
+FIXME scrobbler config warning: kwallet is unavailable
+
+*/
+
+{ lib
+, mkDerivation
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, wrapQtAppsHook
+, kcoreaddons
+, kwidgetsaddons
+, kxmlgui
+, kconfig
+, kdoctools
+, ki18n
+, kiconthemes
+, kio
+, kwallet
+, phonon
+, taglib
+}:
+
+let
+
+in
+mkDerivation rec {
+  pname = "juk";
+  version = "22.08.1";
+
+  # https://invent.kde.org/multimedia/juk
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "multimedia";
+    repo = "juk";
+    rev = "v${version}";
+    sha256 = "sha256-a5ABeAB8bbbB8yTn85nPNZJ22BNfBjs6axHGnWvAk0Y=";
+  };
+
+  buildInputs = [
+    kcoreaddons
+    kiconthemes
+    kconfig
+    ki18n
+    kdoctools
+    kio
+    kxmlgui
+    kwallet # fix? kwallet is unavailable
+    kwidgetsaddons
+    phonon
+    taglib
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  meta = {
+    homepage = "https://apps.kde.org/juk/";
+    description = "audio player, tagger and music collection manager";
+    license = with lib.licenses; [ gpl2Only ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57899333238b..cbff2a96bc41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28911,6 +28911,8 @@ with pkgs;
 
   js8call = qt5.callPackage ../applications/radio/js8call { };
 
+  juk = libsForQt5.callPackage ../applications/audio/juk { };
+
   jwm = callPackage ../applications/window-managers/jwm { };
 
   jwm-settings-manager = callPackage ../applications/window-managers/jwm/jwm-settings-manager.nix { };
