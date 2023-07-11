From: "Taj_ny" <79316397+taj-ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klassy: init at 4.3.breeze5.27.5
Date: Tue, 11 Jul 2023 11:34:26 +0000
Message-ID: <242819.patch.49e83636d6ed@nixpkgs.nixlore.dev>
In-Reply-To: <242819@nixpkgs.nixlore.dev>
References: <242819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242819/commits/49e83636d6ed64d259e3986d9bcc1d0c74857208
X-GitHub-Login: taj-ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/klassy/default.nix | 53 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/data/themes/klassy/default.nix

diff --git a/pkgs/data/themes/klassy/default.nix b/pkgs/data/themes/klassy/default.nix
new file mode 100644
index 000000000000..5acfcabe0be7
--- /dev/null
+++ b/pkgs/data/themes/klassy/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, wrapQtAppsHook
+, cmake
+, extra-cmake-modules
+, frameworkintegration
+, kdecoration
+, kirigami2
+, kcmutils
+, qt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "klassy";
+  version = "4.3.breeze5.27.5";
+
+  src = fetchFromGitHub {
+    owner = "paulmcauley";
+    repo = "klassy";
+    rev = version;
+    hash = "sha256-2qs30L7U5kf1Yf+4Pgsjsyaqf9iIaeuRK25Xtn47AYI=";
+  };
+
+  buildInputs = [
+    frameworkintegration
+    kcmutils
+    kdecoration
+    kirigami2
+    qt5.qtx11extras
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=$out"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DBUILD_TESTING=OFF"
+    "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
+  ];
+
+  meta = {
+    description = "A highly customizable binary Window Decoration and Application Style plugin for recent versions of the KDE Plasma desktop";
+    homepage = "https://github.com/paulmcauley/klassy";
+    changelog = "https://github.com/paulmcauley/klassy/releases/tag/${version}";
+    license = with lib.licenses; [ bsd3 cc0 fdl12Plus gpl2Only gpl2Plus gpl3Only mit ];
+    maintainers = with lib.maintainers; [ taj-ny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37f3bfb16be2..82bc6a7cb59f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28914,6 +28914,8 @@ with pkgs;
 
   khmeros = callPackage ../data/fonts/khmeros { };
 
+  klassy = libsForQt5.callPackage ../data/themes/klassy { };
+
   knewave = callPackage ../data/fonts/knewave { };
 
   kochi-substitute = callPackage ../data/fonts/kochi-substitute { };
