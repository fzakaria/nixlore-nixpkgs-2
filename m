From: "marius david" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-rounded-corners: init at 2021-11-06
Date: Thu, 16 Dec 2021 10:12:24 +0000
Message-ID: <150947.patch.90b0e30b3a9a@nixpkgs.nixlore.dev>
In-Reply-To: <150947@nixpkgs.nixlore.dev>
References: <150947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150947/commits/90b0e30b3a9a59bb56315edac273d62e0bd96bd5
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../3rdparty/kwin/kde-rounded-corners.nix     | 49 +++++++++++++++++++
 pkgs/desktops/plasma-5/default.nix            |  1 +
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/desktops/plasma-5/3rdparty/kwin/kde-rounded-corners.nix

diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/kde-rounded-corners.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/kde-rounded-corners.nix
new file mode 100644
index 000000000000..fe74809ff830
--- /dev/null
+++ b/pkgs/desktops/plasma-5/3rdparty/kwin/kde-rounded-corners.nix
@@ -0,0 +1,49 @@
+{ pkgs, qtbase, qttools, qtx11extras, kconfig, kcoreaddons, ki18n,
+kio, kglobalaccel, kinit, kwin, xorg, libepoxy, lib }:
+
+{
+  kde-rounded-corner = pkgs.stdenv.mkDerivation {
+    pname = "kde-rounded-corners";
+    version = "2021-11-06";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "matinlotfali";
+      repo = "KDE-Rounded-Corners";
+      rev = "8ad8f5f5eff9d1625abc57cb24dc484d51f0e1bd";
+      sha256 = "sha256-N6DBsmHGTmLTKNxqgg7bn06BmLM2fLdtFG2AJo+benU=";
+    };
+
+    dontWrapQtApps = true;
+
+    prePatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace $\{MODULEPATH} "$out/lib/qt-${qtbase.version}/plugins" \
+        --replace $\{DATAPATH} "$out/share"
+    '';
+    #for some reason, settings these in value in CMakeFlags doesn't work
+
+    nativeBuildInputs = [ pkgs.cmake pkgs.extra-cmake-modules ];
+
+    buildInputs = [
+      qtbase
+      qttools
+      qtx11extras
+      kconfig
+      kcoreaddons
+      ki18n
+      kio
+      kglobalaccel
+      kinit
+      kwin
+      xorg.libXdmcp
+      libepoxy
+    ];
+
+    meta = with lib; {
+      description = "Kwin effect making have rounded corners";
+      homepage = "https://github.com/matinlotfali/KDE-Rounded-Corners";
+      license = licenses.gpl3;
+      maintainers = [ maintainers.marius851000 ];
+    };
+  };
+}
diff --git a/pkgs/desktops/plasma-5/default.nix b/pkgs/desktops/plasma-5/default.nix
index dd3634ac7cd3..147d605f9eb9 100644
--- a/pkgs/desktops/plasma-5/default.nix
+++ b/pkgs/desktops/plasma-5/default.nix
@@ -158,6 +158,7 @@ let
         plasma-applet-caffeine-plus = callPackage ./3rdparty/addons/caffeine-plus.nix { };
         plasma-applet-virtual-desktop-bar = callPackage ./3rdparty/addons/virtual-desktop-bar.nix { };
         bismuth = callPackage ./3rdparty/addons/bismuth { };
+        kde-rounded-corners = callPackage ./3rdparty/kwin/kde-rounded-corners.nix { };
         kwin-dynamic-workspaces = callPackage ./3rdparty/kwin/scripts/dynamic-workspaces.nix { };
         kwin-tiling = callPackage ./3rdparty/kwin/scripts/tiling.nix { };
         krohnkite = callPackage ./3rdparty/kwin/scripts/krohnkite.nix { };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 222c6ac0474f..2d65ad604fe8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1228,6 +1228,7 @@ mapAliases ({
   inherit (plasma5Packages.thirdParty)
     plasma-applet-caffeine-plus
     plasma-applet-virtual-desktop-bar
+    kde-rounded-corners
     kwin-dynamic-workspaces
     kwin-tiling
     krohnkite
