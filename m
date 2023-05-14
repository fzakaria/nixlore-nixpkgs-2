From: "Christian Bourjau" <christian.bourjau@quantco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft_gsl: 3.1.0 -> 4.0.0
Date: Sun, 14 May 2023 15:07:36 +0000
Message-ID: <231860.patch.d06cfe9acbd1@nixpkgs.nixlore.dev>
In-Reply-To: <231860@nixpkgs.nixlore.dev>
References: <231860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231860/commits/d06cfe9acbd172a3f156ba62098c63f002976f33
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/microsoft/GSL/releases/tag/v4.0.0

Version 3.1.0 is still available as microsoft_gsl_3.
---
 .../telegram/kotatogram-desktop/default.nix   |  6 +--
 .../terminal-emulators/contour/default.nix    |  4 +-
 .../development/libraries/microsoft_gsl/3.nix | 15 ++++++
 .../development/libraries/microsoft_gsl/4.nix |  9 ++++
 .../libraries/microsoft_gsl/default.nix       | 46 -------------------
 .../libraries/microsoft_gsl/generic.nix       | 43 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 7 files changed, 75 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/development/libraries/microsoft_gsl/3.nix
 create mode 100644 pkgs/development/libraries/microsoft_gsl/4.nix
 delete mode 100644 pkgs/development/libraries/microsoft_gsl/default.nix
 create mode 100644 pkgs/development/libraries/microsoft_gsl/generic.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index 36b2b6bc50bf..acdaeae4a557 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -29,7 +29,7 @@
 , jemalloc
 , rnnoise
 , abseil-cpp
-, microsoft_gsl
+, microsoft_gsl_3
 , wayland
 , libicns
 , Cocoa
@@ -140,7 +140,7 @@ stdenv.mkDerivation rec {
     tl-expected
     rnnoise
     tg_owt
-    microsoft_gsl
+    microsoft_gsl_3
   ] ++ lib.optionals stdenv.isLinux [
     kwayland
     alsa-lib
@@ -199,7 +199,7 @@ stdenv.mkDerivation rec {
   preFixup = ''
     binName=${if stdenv.isLinux then "kotatogram-desktop" else "Kotatogram"}
     remove-references-to -t ${stdenv.cc.cc} $out/bin/$binName
-    remove-references-to -t ${microsoft_gsl} $out/bin/$binName
+    remove-references-to -t ${microsoft_gsl_3} $out/bin/$binName
     remove-references-to -t ${tg_owt.dev} $out/bin/$binName
   '';
 
diff --git a/pkgs/applications/terminal-emulators/contour/default.nix b/pkgs/applications/terminal-emulators/contour/default.nix
index 0e74c2046c05..1b3c1ab4f97e 100644
--- a/pkgs/applications/terminal-emulators/contour/default.nix
+++ b/pkgs/applications/terminal-emulators/contour/default.nix
@@ -11,7 +11,7 @@
 , boost
 , catch2
 , fmt
-, microsoft_gsl
+, microsoft_gsl_3
 , range-v3
 , yaml-cpp
 , ncurses
@@ -62,7 +62,7 @@ mkDerivation rec {
     boost
     catch2
     fmt
-    microsoft_gsl
+    microsoft_gsl_3
     range-v3
     yaml-cpp
   ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.libs.utmp ];
diff --git a/pkgs/development/libraries/microsoft_gsl/3.nix b/pkgs/development/libraries/microsoft_gsl/3.nix
new file mode 100644
index 000000000000..b3d96954bb70
--- /dev/null
+++ b/pkgs/development/libraries/microsoft_gsl/3.nix
@@ -0,0 +1,15 @@
+{ fetchpatch
+, callPackage
+}:
+
+callPackage ./generic.nix {
+  version = "3.1.0";
+  hash = "sha256-gIpyuNlp3mvR8r1Azs2r76ElEodykRLGAwMN4BDJez0=";
+  patches = [
+    # Search for GoogleTest via pkg-config first, ref: https://github.com/NixOS/nixpkgs/pull/130525
+    (fetchpatch {
+      url = "https://github.com/microsoft/GSL/commit/f5cf01083baf7e8dc8318db3648bc6098dc32d67.patch";
+      sha256 = "sha256-HJxG87nVFo1CGNivCqt/JhjTj2xLzQe8bF5Km7/KG+Y=";
+    })
+  ];
+}
diff --git a/pkgs/development/libraries/microsoft_gsl/4.nix b/pkgs/development/libraries/microsoft_gsl/4.nix
new file mode 100644
index 000000000000..7606954335bc
--- /dev/null
+++ b/pkgs/development/libraries/microsoft_gsl/4.nix
@@ -0,0 +1,9 @@
+{ fetchpatch
+, callPackage
+}:
+
+callPackage ./generic.nix {
+  version = "4.0.0";
+  hash = "sha256-cXDFqt2KgMFGfdh6NGE+JmP4R0Wm9LNHM0eIblYe6zU=";
+  patches = [ ];
+}
diff --git a/pkgs/development/libraries/microsoft_gsl/default.nix b/pkgs/development/libraries/microsoft_gsl/default.nix
deleted file mode 100644
index 35765ff2d43f..000000000000
--- a/pkgs/development/libraries/microsoft_gsl/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, gtest
-, fetchpatch
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "microsoft_gsl";
-  version = "3.1.0";
-
-  src = fetchFromGitHub {
-    owner = "Microsoft";
-    repo = "GSL";
-    rev = "v${version}";
-    sha256 = "sha256-gIpyuNlp3mvR8r1Azs2r76ElEodykRLGAwMN4BDJez0=";
-  };
-
-  patches = [
-    # Search for GoogleTest via pkg-config first, ref: https://github.com/NixOS/nixpkgs/pull/130525
-    (fetchpatch {
-      url = "https://github.com/microsoft/GSL/commit/f5cf01083baf7e8dc8318db3648bc6098dc32d67.patch";
-      sha256 = "sha256-HJxG87nVFo1CGNivCqt/JhjTj2xLzQe8bF5Km7/KG+Y=";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ gtest ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "C++ Core Guideline support library";
-    longDescription = ''
-      The Guideline Support Library (GSL) contains functions and types that are suggested for
-      use by the C++ Core Guidelines maintained by the Standard C++ Foundation.
-      This package contains Microsoft's implementation of GSL.
-    '';
-    homepage = "https://github.com/Microsoft/GSL";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ thoughtpolice yuriaisaka ];
-  };
-}
diff --git a/pkgs/development/libraries/microsoft_gsl/generic.nix b/pkgs/development/libraries/microsoft_gsl/generic.nix
new file mode 100644
index 000000000000..bc2d552af453
--- /dev/null
+++ b/pkgs/development/libraries/microsoft_gsl/generic.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, hash
+, version
+, patches
+
+, cmake
+, gtest
+, fetchpatch
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "microsoft_gsl";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Microsoft";
+    repo = "GSL";
+    rev = "v${version}";
+    inherit hash;
+  };
+  inherit patches;
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ gtest ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "C++ Core Guideline support library";
+    longDescription = ''
+      The Guideline Support Library (GSL) contains functions and types that are suggested for
+      use by the C++ Core Guidelines maintained by the Standard C++ Foundation.
+      This package contains Microsoft's implementation of GSL.
+    '';
+    homepage = "https://github.com/Microsoft/GSL";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ thoughtpolice yuriaisaka ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbca18144b4e..8306f69bb80d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22762,7 +22762,9 @@ with pkgs;
 
   mhddfs = callPackage ../tools/filesystems/mhddfs { };
 
-  microsoft_gsl = callPackage ../development/libraries/microsoft_gsl { };
+  microsoft_gsl = microsoft_gsl_4;
+  microsoft_gsl_4 = callPackage ../development/libraries/microsoft_gsl/4.nix { };
+  microsoft_gsl_3 = callPackage ../development/libraries/microsoft_gsl/3.nix { };
 
   microsoft-edge = callPackage (import ../applications/networking/browsers/microsoft-edge).stable { };
   microsoft-edge-beta = callPackage (import ../applications/networking/browsers/microsoft-edge).beta { };
