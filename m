From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mauikit-station: init at 2.1.1
Date: Sun, 09 Jan 2022 12:44:42 +0000
Message-ID: <154134.patch.e347fe7549f0@nixpkgs.nixlore.dev>
In-Reply-To: <154134@nixpkgs.nixlore.dev>
References: <154134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154134/commits/e347fe7549f04fd93157758e3cf0d64b0398bc82
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/maui-station/default.nix             | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/misc/maui-station/default.nix

diff --git a/pkgs/applications/misc/maui-station/default.nix b/pkgs/applications/misc/maui-station/default.nix
new file mode 100644
index 000000000000..fabadb5bc574
--- /dev/null
+++ b/pkgs/applications/misc/maui-station/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, mkDerivation
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, applet-window-buttons
+, karchive
+, kcoreaddons
+, ki18n
+, kio
+, kirigami2
+, mauikit
+, mauikit-filebrowsing
+, qtmultimedia
+, qtquickcontrols2
+, qmltermwidget
+}:
+
+mkDerivation rec {
+  pname = "station";
+  version = "2.1.1";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "maui";
+    repo = "station";
+    rev = "v${version}";
+    sha256 = "sha256-3kKN/uITyJ//8FuwK1C2cJOfie7OS4oF0tAI2KEb05g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    applet-window-buttons
+    karchive
+    kcoreaddons
+    ki18n
+    kio
+    kirigami2
+    mauikit
+    mauikit-filebrowsing
+    qtmultimedia
+    qtquickcontrols2
+    qmltermwidget
+  ];
+
+  meta = with lib; {
+    description = "Convergent terminal emulator";
+    homepage = "https://invent.kde.org/maui/station";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9331260436c4..a4566039616b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28505,6 +28505,8 @@ with pkgs;
 
   sndpeek = callPackage ../applications/audio/sndpeek { };
 
+  maui-station = libsForQt5.callPackage ../applications/misc/maui-station { };
+
   sxhkd = callPackage ../applications/window-managers/sxhkd { };
 
   mpop = callPackage ../applications/networking/mpop {
