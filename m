From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eontimer: init at unstable-2020-05-22
Date: Mon, 05 Dec 2022 16:52:40 +0000
Message-ID: <204656.patch.d32fc553c992@nixpkgs.nixlore.dev>
In-Reply-To: <204656@nixpkgs.nixlore.dev>
References: <204656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204656/commits/d32fc553c992de9ab90d338f1eb7a07133fa91a5
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/eontimer/default.nix         | 67 +++++++++++++++++++
 .../eontimer/set-desktop-file-name.patch      | 12 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 81 insertions(+)
 create mode 100644 pkgs/tools/games/eontimer/default.nix
 create mode 100644 pkgs/tools/games/eontimer/set-desktop-file-name.patch

diff --git a/pkgs/tools/games/eontimer/default.nix b/pkgs/tools/games/eontimer/default.nix
new file mode 100644
index 000000000000..ffb243ec8747
--- /dev/null
+++ b/pkgs/tools/games/eontimer/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenv
+, copyDesktopItems
+, makeDesktopItem
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, sfml
+, qtbase
+, qttools
+, qtsass
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "eontimer";
+  version = "unstable-2020-05-22";
+
+  src = fetchFromGitHub {
+    owner = "DasAmpharos";
+    repo = "EonTimer";
+    rev = "d53e42a508de4003b719791ce36e37a8f49dbfc9";
+    sha256 = "jelFKEaifMOtKWJIkJvDMoP+dsQOfNPkx9YjyK4HVj4=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/DasAmpharos/EonTimer/pull/95/commits/70685414d8f052394badd0f45daff4083018c788.patch";
+      sha256 = "AcExUornaHtvEgg3TzAkf9TCXAJ0kdgcV++yUTxX3NI=";
+    })
+    ./set-desktop-file-name.patch
+  ];
+
+  preConfigure = ''
+    qtsass -o resources/styles resources/styles
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D EonTimer $out/bin/EonTimer
+    install -Dm 644 $src/docs/icon.svg $out/share/pixmaps/EonTimer.svg
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [ cmake qtsass wrapQtAppsHook copyDesktopItems ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "eontimer";
+      exec = "EonTimer";
+      icon = "EonTimer";
+      comment = "Timer designed for Pokémon RNG";
+      desktopName = "EonTimer";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  buildInputs = [ qtbase qttools sfml ];
+
+  meta = with lib; {
+    homepage = "https://github.com/DasAmpharos/EonTimer";
+    description = "Timer designed for Pokémon RNG";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ leo60228 ];
+  };
+}
diff --git a/pkgs/tools/games/eontimer/set-desktop-file-name.patch b/pkgs/tools/games/eontimer/set-desktop-file-name.patch
new file mode 100644
index 000000000000..905790df91e6
--- /dev/null
+++ b/pkgs/tools/games/eontimer/set-desktop-file-name.patch
@@ -0,0 +1,12 @@
+diff --git a/src/main.cpp b/src/main.cpp
+index 8ad1666..37cce71 100644
+--- a/src/main.cpp
++++ b/src/main.cpp
+@@ -8,6 +8,7 @@ int main(int argc, char **argv) {
+     QCoreApplication::setApplicationName(APP_NAME);
+     QCoreApplication::setOrganizationName("DylanMeadows");
+     QCoreApplication::setOrganizationDomain("io.github.dylmeadows");
++    QGuiApplication::setDesktopFileName("eontimer");
+     qRegisterMetaTypeStreamOperators<QList<int>>("QList<int>");
+ 
+     gui::ApplicationWindow window;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9df105c5763..e5a30d418ad9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7535,6 +7535,8 @@ with pkgs;
 
   eot_utilities = callPackage ../tools/misc/eot-utilities { };
 
+  eontimer = libsForQt5.callPackage ../tools/games/eontimer { };
+
   eplot = callPackage ../tools/graphics/eplot { };
 
   epstool = callPackage ../tools/graphics/epstool { };
