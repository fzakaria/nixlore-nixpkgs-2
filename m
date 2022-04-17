From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] dab_lib: init at 20211228
Date: Sun, 17 Apr 2022 16:52:06 +0000
Message-ID: <169078.patch.f620a76e02ce@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078/commits/f620a76e02ceaa89d2826ed92b42814b61abe07d
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added dab_lib dependency to sdrangel
---
 maintainers/maintainer-list.nix               |  6 ++++
 pkgs/applications/radio/sdrangel/default.nix  |  3 ++
 .../development/libraries/dab_lib/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/dab_lib/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a28165c3e298..b382c553d9a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -536,6 +536,12 @@
     githubId = 782180;
     name = "Alex Vorobiev";
   };
+  alexwinter = {
+    email = "git@alexwinter.net";
+    github = "lxwntr";
+    githubId = 50754358;
+    name = "Alex Winter";
+  };
   alexeyre = {
     email = "A.Eyre@sms.ed.ac.uk";
     github = "alexeyre";
diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index dd9cb5f758bb..115a0625ad18 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -4,6 +4,7 @@
 , cm256cc
 , cmake
 , codec2
+, dab_lib
 , faad2
 , fetchFromGitHub
 , fetchpatch
@@ -67,6 +68,7 @@ mkDerivation rec {
     boost
     cm256cc
     codec2
+    dab_lib
     faad2
     ffmpeg
     fftwFloat
@@ -98,6 +100,7 @@ mkDerivation rec {
   cmakeFlags = [
     "-DDEBUG_OUTPUT=ON"
     "-DRX_SAMPLE_24BIT=ON"
+    "-DDAB_DIR=${dab_lib}"
     "-DLIBSERIALDV_INCLUDE_DIR:PATH=${serialdv}/include/serialdv"
     "-DLIMESUITE_INCLUDE_DIR:PATH=${limesuite}/include"
     "-DLIMESUITE_LIBRARY:FILEPATH=${limesuite}/lib/libLimeSuite.so"
diff --git a/pkgs/development/libraries/dab_lib/default.nix b/pkgs/development/libraries/dab_lib/default.nix
new file mode 100644
index 000000000000..5120f7cc99ec
--- /dev/null
+++ b/pkgs/development/libraries/dab_lib/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
+, faad2, fftwFloat, zlib
+} :
+
+stdenv.mkDerivation {
+  pname = "dab_lib";
+  version = "20211228";
+
+  src = fetchFromGitHub {
+    owner = "JvanKatwijk";
+    repo = "dab-cmdline";
+    rev = "d23adb3616bb11d98a909aceecb5a3b9507a674c";
+    sha256 = "sha256-n/mgsldgXEOLHZEL1cmsqXgFXByWoMeNXNoDWqPpipA=";
+  };
+
+  sourceRoot = "source/library/";
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ faad2 fftwFloat zlib ];
+
+  meta = with lib; {
+    description = "DAB/DAB+ decoding library";
+    homepage = "https://github.com/JvanKatwijk/dab-cmdline";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ alexwinter ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ce6d217dd35..553e7068ac8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3209,6 +3209,8 @@ with pkgs;
 
   cucumber = callPackage ../development/tools/cucumber {};
 
+  dab_lib = callPackage ../development/libraries/dab_lib {};
+
   dabet = callPackage ../tools/misc/dabet { };
 
   dabtools = callPackage ../applications/radio/dabtools { };
