From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pure-maps: fix build with s2geometry 0.11.1
Date: Sat, 26 Nov 2022 21:23:40 +0000
Message-ID: <203123.patch.5523c5e72d20@nixpkgs.nixlore.dev>
In-Reply-To: <203123@nixpkgs.nixlore.dev>
References: <203123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203123/commits/5523c5e72d20b574a367560c15ff29fb92bd1993
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pure-maps/default.nix | 15 ++++++++++++---
 pkgs/top-level/all-packages.nix              |  4 +++-
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/pure-maps/default.nix b/pkgs/applications/misc/pure-maps/default.nix
index 1531d6edb7a8..979788f23d36 100644
--- a/pkgs/applications/misc/pure-maps/default.nix
+++ b/pkgs/applications/misc/pure-maps/default.nix
@@ -1,6 +1,6 @@
-{ lib, mkDerivation, fetchFromGitHub
+{ lib, mkDerivation, fetchFromGitHub, fetchpatch
 , cmake, qttools, kirigami2, qtquickcontrols2, qtlocation, qtsensors
-, nemo-qml-plugin-dbus, mapbox-gl-qml, s2geometry
+, nemo-qml-plugin-dbus, mapbox-gl-qml, s2geometry, abseil-cpp
 , python3, pyotherside
 }:
 
@@ -16,6 +16,14 @@ mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # Fix build failure with s2geometry 0.11.1
+    (fetchpatch {
+      url = "https://github.com/rinigus/pure-maps/commit/9f1e3124cf876ca5ab26d717a34e8d925834b044.patch";
+      hash = "sha256-N2FxxJ9qFTRi2cGXl85IySrmc9p6fR3ak9J9QsVzprQ=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake python3 qttools python3.pkgs.wrapPython
   ];
@@ -23,9 +31,10 @@ mkDerivation rec {
   buildInputs = [
     kirigami2 qtquickcontrols2 qtlocation qtsensors
     nemo-qml-plugin-dbus pyotherside mapbox-gl-qml s2geometry
+    (abseil-cpp.override { cxxStandard = "14"; })
   ];
 
-  cmakeFlags = [ "-DFLAVOR=kirigami" ];
+  cmakeFlags = [ "-DFLAVOR=kirigami" "-DCMAKE_CXX_STANDARD=14" ];
 
   pythonPath = with python3.pkgs; [ gpxpy ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 176e7a1d18f2..6bf8abb3ed32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32704,7 +32704,9 @@ with pkgs;
 
   puremapping = callPackage ../applications/audio/pd-plugins/puremapping { };
 
-  pure-maps = libsForQt5.callPackage ../applications/misc/pure-maps { };
+  pure-maps = libsForQt5.callPackage ../applications/misc/pure-maps {
+    abseil-cpp = abseil-cpp_202401;
+  };
 
   pwdsafety = callPackage ../tools/security/pwdsafety { };
 
