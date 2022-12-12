From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maui-shell: init at 0.5.6
Date: Mon, 12 Dec 2022 16:18:10 +0000
Message-ID: <205800.patch.6bd1b2ff01f6@nixpkgs.nixlore.dev>
In-Reply-To: <205800@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800/commits/6bd1b2ff01f6c64b81d6aa25af0c2e8e38398417
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/maui-shell/default.nix    | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/applications/window-managers/maui-shell/default.nix

diff --git a/pkgs/applications/window-managers/maui-shell/default.nix b/pkgs/applications/window-managers/maui-shell/default.nix
new file mode 100644
index 000000000000..e1abf6676b50
--- /dev/null
+++ b/pkgs/applications/window-managers/maui-shell/default.nix
@@ -0,0 +1,87 @@
+{ lib
+, pkgs
+, mkDerivation
+, fetchFromGitHub
+, qtquickcontrols2
+, cmake
+, extra-cmake-modules
+, kio
+, krunner
+, prison
+, knotifyconfig
+, kidletime
+, kpeople
+, kdesu
+, kactivities-stats
+, ktexteditor
+, kinit
+, kunitconversion
+, kitemmodels
+, phonon
+, polkit-qt
+, polkit
+, mauikit
+, mauikit-filebrowsing
+, bluedevil
+, plasma-nm
+, plasma-pa
+, bluez-qt
+, maui-core
+, cask-server
+, mauiman
+, mauikit-calendar
+, qtmultimedia
+}:
+
+mkDerivation rec {
+  pname = "maui-shell";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "Nitrux";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-lhTtIHE+FUgZFaPYoIRgLPrBUPISeXHCg3rn0FlQg7w=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    bluedevil
+    bluez-qt
+    cask-server
+    kactivities-stats
+    kdesu
+    kidletime
+    kinit
+    kitemmodels
+    knotifyconfig
+    krunner
+    kunitconversion
+    kpeople
+    ktexteditor
+    mauikit
+    mauikit-calendar
+    mauikit-filebrowsing
+    mauiman
+    maui-core
+    phonon
+    plasma-nm
+    plasma-pa
+    polkit
+    polkit-qt
+    prison
+    qtmultimedia
+    qtquickcontrols2
+  ];
+
+  meta = with lib; {
+    description = "A convergent shell for desktops, tablets, and phones";
+    homepage = "https://github.com/Nitrux/maui-shell";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a13a4a8fa98..af5d1f1f7ad8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9416,6 +9416,8 @@ with pkgs;
 
   mars-mips = callPackage ../development/tools/mars-mips { };
 
+  maui-shell = libsForQt5.callPackage ../applications/window-managers/maui-shell { };
+
   mawk = callPackage ../tools/text/mawk { };
 
   mb2md = callPackage ../tools/text/mb2md { };
