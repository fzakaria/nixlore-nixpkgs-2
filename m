From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libsForQt5.maui-core: init at 0.5.6
Date: Mon, 12 Dec 2022 16:18:11 +0000
Message-ID: <205800.patch.0d48f4092151@nixpkgs.nixlore.dev>
In-Reply-To: <205800@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800/commits/0d48f4092151f18d5fa3e9712127edef89d68786
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/maui-core/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/qt5-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/maui-core/default.nix

diff --git a/pkgs/development/libraries/maui-core/default.nix b/pkgs/development/libraries/maui-core/default.nix
new file mode 100644
index 000000000000..4b9491ed9c32
--- /dev/null
+++ b/pkgs/development/libraries/maui-core/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, pkgs
+, mkDerivation
+, libcanberra
+, pulseaudio
+, fetchFromGitHub
+, cmake
+, extra-cmake-modules
+, kio
+, kidletime
+}:
+
+mkDerivation rec {
+  pname = "maui-core";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "Nitrux";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-58ja76N7LrJ0f/SsNMYr7Z9hdW60PwsNlTkHQ+NEdUM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    kidletime
+    kio
+    libcanberra
+    pulseaudio
+  ];
+
+  meta = with lib; {
+    description = "Core libraries to manage the desktop to be shared between Maui Settings and Cask";
+    homepage = "https://github.com/Nitrux/maui-core";
+    # Missing license information https://github.com/Nitrux/maui-core/issues/1
+    license = licenses.unfree;
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 116ad216e025..f8139b7dab52 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -152,6 +152,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   maplibre-gl-native = callPackage ../development/libraries/maplibre-gl-native { };
 
+  maui-core = libsForQt5.callPackage ../development/libraries/maui-core { };
+
   mlt = callPackage ../development/libraries/mlt/qt-5.nix { };
 
   phonon = callPackage ../development/libraries/phonon { };
