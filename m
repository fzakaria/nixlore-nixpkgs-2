From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] sdrangel: 6.18.1 -> 6.20.2
Date: Sun, 17 Apr 2022 16:52:03 +0000
Message-ID: <169078.patch.9a3697a15734@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078/commits/9a3697a15734a3e7c4838e13f4ea0931b74fbd3e
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to latest version
Added required dependency
Match cflags to upstream build instructions
Backport fix core dump on unloading DATV or DSD decoder
---
 pkgs/applications/radio/sdrangel/default.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index 2f66de63428c..bff5113ae7d3 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -4,6 +4,7 @@
 , cmake
 , codec2
 , fetchFromGitHub
+, fetchpatch
 , fftwFloat
 , glew
 , hackrf
@@ -24,6 +25,7 @@
 , qtmultimedia
 , qtserialport
 , qtspeech
+, qtwebengine
 , qtwebsockets
 , rtl-sdr
 , serialdv
@@ -33,16 +35,25 @@
 
 mkDerivation rec {
   pname = "sdrangel";
-  version = "6.18.1";
+  version = "6.20.2";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     rev = "v${version}";
-    sha256 = "sha256-gf+RUOcki0pi3UH4NHFsmbTV04HUG16UC4jcUjyeip4=";
+    sha256 = "sha256-4RvOXC4I0njkMQqYiQODtJB2bYfw6Kt6z3Ek63BOVYg=";
     fetchSubmodules = false;
   };
 
+  patches = [
+    # Fixes a core dump bug when unloading DATV or DSD decoder, backport from v7 branch
+    # Should be removed if v7 is released or backported upstream
+    (fetchpatch {
+      url = "https://github.com/f4exb/sdrangel/commit/98a3a76ca111652a7e6714e9231e6c42bb212a0b.patch";
+      sha256 = "sha256-Fgs4u6rSUyhvYJ66ywH6PTBrj9fSWWtR9QGFb8dEEdY=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [
@@ -66,6 +77,7 @@ mkDerivation rec {
     qtmultimedia
     qtserialport
     qtspeech
+    qtwebengine
     qtwebsockets
     rtl-sdr
     serialdv
@@ -74,6 +86,8 @@ mkDerivation rec {
   ];
 
   cmakeFlags = [
+    "-DDEBUG_OUTPUT=ON"
+    "-DRX_SAMPLE_24BIT=ON"
     "-DLIBSERIALDV_INCLUDE_DIR:PATH=${serialdv}/include/serialdv"
     "-DLIMESUITE_INCLUDE_DIR:PATH=${limesuite}/include"
     "-DLIMESUITE_LIBRARY:FILEPATH=${limesuite}/lib/libLimeSuite.so"
