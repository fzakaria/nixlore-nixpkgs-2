From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] dfilemanager: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:51 +0000
Message-ID: <179279.patch.e5d16d10911b@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/e5d16d10911b70d39ac6268f2b86477b6d35c4d1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/dfilemanager/default.nix    | 25 +++++++++++++++++++
 .../misc/dfilemanager/default.nix             | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 26 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/applications/file-managers/dfilemanager/default.nix
 delete mode 100644 pkgs/applications/misc/dfilemanager/default.nix

diff --git a/pkgs/applications/file-managers/dfilemanager/default.nix b/pkgs/applications/file-managers/dfilemanager/default.nix
new file mode 100644
index 000000000000..6a9453eb583a
--- /dev/null
+++ b/pkgs/applications/file-managers/dfilemanager/default.nix
@@ -0,0 +1,25 @@
+{ lib, mkDerivation, fetchFromGitHub, cmake, file, qtbase, qttools, solid }:
+
+mkDerivation {
+  pname = "dfilemanager";
+  version = "unstable-2020-09-04";
+
+  src = fetchFromGitHub {
+    owner = "probonopd";
+    repo = "dfilemanager";
+    rev = "c592d643d76942dc2c2ccb6e4bfdf53f5e805e48";
+    sha256 = "7hIgaWjjOck5i4QbeVeQK7yrjK4yDoAZ5qY9RhM5ABY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ qtbase qttools file solid ];
+
+  cmakeFlags = [ "-DQT5BUILD=true" ];
+
+  meta = {
+    homepage = "http://dfilemanager.sourceforge.net/";
+    description = "File manager written in Qt/C++";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/applications/misc/dfilemanager/default.nix b/pkgs/applications/misc/dfilemanager/default.nix
deleted file mode 100644
index 6a9453eb583a..000000000000
--- a/pkgs/applications/misc/dfilemanager/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, mkDerivation, fetchFromGitHub, cmake, file, qtbase, qttools, solid }:
-
-mkDerivation {
-  pname = "dfilemanager";
-  version = "unstable-2020-09-04";
-
-  src = fetchFromGitHub {
-    owner = "probonopd";
-    repo = "dfilemanager";
-    rev = "c592d643d76942dc2c2ccb6e4bfdf53f5e805e48";
-    sha256 = "7hIgaWjjOck5i4QbeVeQK7yrjK4yDoAZ5qY9RhM5ABY=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ qtbase qttools file solid ];
-
-  cmakeFlags = [ "-DQT5BUILD=true" ];
-
-  meta = {
-    homepage = "http://dfilemanager.sourceforge.net/";
-    description = "File manager written in Qt/C++";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6a4188bf137..c06effdc4978 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26021,7 +26021,7 @@ with pkgs;
 
   dfasma = libsForQt5.callPackage ../applications/audio/dfasma { };
 
-  dfilemanager = libsForQt5.callPackage ../applications/misc/dfilemanager { };
+  dfilemanager = libsForQt5.callPackage ../applications/file-managers/dfilemanager { };
 
   dht = callPackage ../applications/networking/p2p/dht { };
 
