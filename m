From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] sgp4: init at 20210111
Date: Sun, 17 Apr 2022 16:52:09 +0000
Message-ID: <169078.patch.eacaa7676c01@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078/commits/eacaa7676c011ea643538dd57db183b41facc585
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added sgp4 dependency to sdrangel
---
 pkgs/applications/radio/sdrangel/default.nix |  3 +++
 pkgs/development/libraries/sgp4/default.nix  | 24 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/sgp4/default.nix

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index 18424a37044f..1256bb8cb92d 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -37,6 +37,7 @@
 , rtl-sdr
 , sdrplay_source ? false, sdrplay
 , serialdv
+, sgp4
 , soapysdr-with-plugins
 , uhd
 }:
@@ -96,6 +97,7 @@ mkDerivation rec {
     qtwebsockets
     rtl-sdr
     serialdv
+    sgp4
     soapysdr-with-plugins
     uhd
   ]
@@ -109,6 +111,7 @@ mkDerivation rec {
     "-DLIBSERIALDV_INCLUDE_DIR:PATH=${serialdv}/include/serialdv"
     "-DLIMESUITE_INCLUDE_DIR:PATH=${limesuite}/include"
     "-DLIMESUITE_LIBRARY:FILEPATH=${limesuite}/lib/libLimeSuite.so"
+    "-DSGP4_DIR=${sgp4}"
     "-DSOAPYSDR_DIR=${soapysdr-with-plugins}"
   ];
 
diff --git a/pkgs/development/libraries/sgp4/default.nix b/pkgs/development/libraries/sgp4/default.nix
new file mode 100644
index 000000000000..a5468ccc43f2
--- /dev/null
+++ b/pkgs/development/libraries/sgp4/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config } :
+
+stdenv.mkDerivation {
+  pname = "sgp4";
+  version = "20210111";
+
+  src = fetchFromGitHub {
+    owner = "dnwrnr";
+    repo = "sgp4";
+    rev = "ca9d4d97af4ee62461de6f13e0c85d1dc6000040";
+    sha256 = "sha256-56It/71R10U+Hnhw2tC16e5fZdyfQ8DLx6LVq65Rjvc=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ ];
+
+  meta = with lib; {
+    description = "Simplified perturbations models library";
+    homepage = "https://github.com/dnwrnr/sgp4";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ alexwinter ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 252ef54dfaca..c13a538ceeda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4201,6 +4201,8 @@ with pkgs;
 
   s2png = callPackage ../tools/graphics/s2png { };
 
+  sgp4 = callPackage ../development/libraries/sgp4 {};
+
   shab = callPackage ../tools/text/shab { };
 
   shell-hist = callPackage ../tools/misc/shell-hist { };
