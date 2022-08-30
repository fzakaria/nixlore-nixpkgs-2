From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cemu-ti: 1.3 -> unstable-2022-06-29
Date: Tue, 30 Aug 2022 08:49:38 +0000
Message-ID: <188939.patch.31161d2fd2f7@nixpkgs.nixlore.dev>
In-Reply-To: <188939@nixpkgs.nixlore.dev>
References: <188939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188939/commits/31161d2fd2f7b33b077c46c171e1bd26a6420384
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/cemu-ti/default.nix          | 45 +++++++++++++++
 .../science/math/cemu/default.nix             | 57 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 46 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/applications/science/math/cemu-ti/default.nix
 delete mode 100644 pkgs/applications/science/math/cemu/default.nix

diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
new file mode 100644
index 000000000000..426cb68b223e
--- /dev/null
+++ b/pkgs/applications/science/math/cemu-ti/default.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, qmake
+, pkg-config
+, wrapQtAppsHook
+, libarchive
+, libpng
+}:
+
+stdenv.mkDerivation rec {
+  pname = "CEmu";
+  version = "unstable-2022-06-29";
+  src = fetchFromGitHub {
+    owner = "CE-Programming";
+    repo = "CEmu";
+    rev = "880d391ba9f8b7b2ec36ab9b45a34e9ecbf744e9";
+    hash = "sha256-aFwGZJceh1jEP8cEajY5wYlSaFuNhYvSoZ/E1QDfJEI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libarchive
+    libpng
+  ];
+
+  qmakeFlags = [
+    "gui/qt"
+  ];
+
+  meta = with lib; {
+    description = "Third-party TI-84 Plus CE / TI-83 Premium CE emulator, focused on developer features";
+    homepage = "https://ce-programming.github.io/CEmu";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ luc65r ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/applications/science/math/cemu/default.nix b/pkgs/applications/science/math/cemu/default.nix
deleted file mode 100644
index 374b245e2499..000000000000
--- a/pkgs/applications/science/math/cemu/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ fetchFromGitHub
-, lib
-, SDL2
-, libGL
-, libarchive
-, libusb-compat-0_1
-, qtbase
-, qmake
-, git
-, libpng
-, pkg-config
-, wrapQtAppsHook
-, stdenv
-}:
-
-stdenv.mkDerivation rec {
-  pname = "CEmu";
-  version = "1.3";
-  src = fetchFromGitHub {
-    owner = "CE-Programming";
-    repo = "CEmu";
-    rev = "v${version}";
-    sha256 = "1wcdnzcqscawj6jfdj5wwmw9g9vsd6a1rx0rrramakxzf8b7g47r";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    qmake
-    git
-    wrapQtAppsHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-    libGL
-    libarchive
-    libusb-compat-0_1
-    qtbase
-    libpng
-  ];
-
-  qmakeFlags = [
-    "gui/qt"
-    "CONFIG+=ltcg"
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/CE-Programming/CEmu/releases/tag/v${version}";
-    description = "Third-party TI-84 Plus CE / TI-83 Premium CE emulator, focused on developer features";
-    homepage = "https://ce-programming.github.io/CEmu";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ luc65r ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
-    broken = stdenv.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0aa3a6fc6249..5f88657fc49c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4938,9 +4938,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Carbon IOKit;
   };
 
-  cemu = qt5.callPackage ../applications/science/math/cemu {
-    stdenv = gcc9Stdenv;
-  };
+  cemu-ti = qt5.callPackage ../applications/science/math/cemu-ti { };
 
   cider = callPackage ../applications/audio/cider { };
 
