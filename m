From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wayqt: init at unstable-2022-09-27
Date: Mon, 10 Oct 2022 13:38:26 +0000
Message-ID: <195371.patch.d278b7be6185@nixpkgs.nixlore.dev>
In-Reply-To: <195371@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371/commits/d278b7be61852cbe42e1543632460184ff22f8af
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wayqt/default.nix | 52 ++++++++++++++++++++
 pkgs/top-level/qt5-packages.nix              |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/libraries/wayqt/default.nix

diff --git a/pkgs/development/libraries/wayqt/default.nix b/pkgs/development/libraries/wayqt/default.nix
new file mode 100644
index 000000000000..2adaf63582af
--- /dev/null
+++ b/pkgs/development/libraries/wayqt/default.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+
+  fetchFromGitLab,
+
+  meson,
+  pkg-config,
+  cmake,
+  qttools,
+  ninja,
+
+  qtbase,
+  wlroots,
+  wayland
+}:
+
+stdenv.mkDerivation {
+  pname = "wayqt";
+  version = "unstable-2022-09-27";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "wayqt";
+    rev = "64b9a4a33e7385f5bc977b8ca1d3ed283bcd89c9";
+    hash = "sha256-S/ncDoRmg/k5c2zPjZZvxNfqFgI+3QHh+iavIuY/fac=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    cmake
+    qttools # lrelease
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    wlroots
+    wayland
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/desktop-frameworks/wayqt";
+    description = "Qt-based library to handle Wayland and Wlroots protocols to be used with any Qt project";
+    maintainers = with maintainers; [ atemu ];
+    platforms = platforms.linux;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 6d66eda3c356..b8abfdb975fd 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -239,6 +239,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   soundkonverter = callPackage ../applications/audio/soundkonverter {};
 
+  wayqt = callPackage ../development/libraries/wayqt/default.nix { };
+
   xp-pen-deco-01-v2-driver = callPackage ../os-specific/linux/xp-pen-drivers/deco-01-v2 { };
 
   xp-pen-g430-driver = callPackage ../os-specific/linux/xp-pen-drivers/g430 { };
