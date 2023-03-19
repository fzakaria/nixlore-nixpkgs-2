From: "Zaechus" <zaechus@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iir1: fix package name
Date: Sun, 19 Mar 2023 02:17:02 +0000
Message-ID: <221942.patch.7de35ca1cc84@nixpkgs.nixlore.dev>
In-Reply-To: <221942@nixpkgs.nixlore.dev>
References: <221942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221942/commits/7de35ca1cc84bcd88dbca0fcf3878316b9a76535
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dosbox-staging/default.nix      |  4 +--
 pkgs/development/libraries/iir1/default.nix   | 28 +++++++++++++++++++
 pkgs/development/libraries/irr1/default.nix   | 28 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 31 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/libraries/iir1/default.nix
 delete mode 100644 pkgs/development/libraries/irr1/default.nix

diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
index 233dffca405e..62331bd62191 100644
--- a/pkgs/applications/emulators/dosbox-staging/default.nix
+++ b/pkgs/applications/emulators/dosbox-staging/default.nix
@@ -9,7 +9,7 @@
 , fluidsynth
 , glib
 , gtest
-, irr1
+, iir1
 , libGL
 , libGLU
 , libjack2
@@ -52,7 +52,7 @@ stdenv.mkDerivation (self: {
     alsa-lib
     fluidsynth
     glib
-    irr1
+    iir1
     libGL
     libGLU
     libjack2
diff --git a/pkgs/development/libraries/iir1/default.nix b/pkgs/development/libraries/iir1/default.nix
new file mode 100644
index 000000000000..d277e14f567a
--- /dev/null
+++ b/pkgs/development/libraries/iir1/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "iir1";
+  version = "1.9.4";
+
+  src = fetchFromGitHub {
+    owner = "berndporr";
+    repo = "iir1";
+    rev = version;
+    hash = "sha256-T8gl51IkZIGq+6D5ge4Kb3wm5aw7Rhphmnf6TTGwHbs=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "A DSP IIR realtime filter library written in C++";
+    downloadPage = "https://github.com/berndporr/iir1";
+    homepage = "http://berndporr.github.io/iir1/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/irr1/default.nix b/pkgs/development/libraries/irr1/default.nix
deleted file mode 100644
index 8740919ce3ae..000000000000
--- a/pkgs/development/libraries/irr1/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-}:
-
-stdenv.mkDerivation rec {
-  pname = "irr1";
-  version = "1.9.4";
-
-  src = fetchFromGitHub {
-    owner = "berndporr";
-    repo = "iir1";
-    rev = version;
-    hash = "sha256-T8gl51IkZIGq+6D5ge4Kb3wm5aw7Rhphmnf6TTGwHbs=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    description = "A DSP IIR realtime filter library written in C++";
-    downloadPage = "https://github.com/berndporr/iir1";
-    homepage = "http://berndporr.github.io/iir1/";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c5b98dbafdf..18e4bcc47166 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20771,7 +20771,7 @@ with pkgs;
 
   ip2location-c = callPackage ../development/libraries/ip2location-c { };
 
-  irr1 = callPackage ../development/libraries/irr1 { };
+  iir1 = callPackage ../development/libraries/iir1 { };
 
   irrlicht = if !stdenv.isDarwin then
     callPackage ../development/libraries/irrlicht { }
