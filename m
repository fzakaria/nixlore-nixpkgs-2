From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/61] fftw FIXME FFTW3LibraryDepends.cmake FFTW3::fftw3 target was not found
Date: Mon, 30 Jan 2023 10:02:28 +0000
Message-ID: <213532.patch.35f6a24ba750@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/35f6a24ba750110aa6205f2428caa1c2694b62a0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fftw/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index d480a45deb1d..2e4bb5f26aff 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -60,6 +60,24 @@ stdenv.mkDerivation rec {
 
   # fix $out/lib/cmake/fftw3/FFTW3Config.cmake
   # include ("${CMAKE_CURRENT_LIST_DIR}/FFTW3LibraryDepends.cmake")
+/*
+FIXME this is probably wrong, FFTW3LibraryDepends.cmake should have some content
+CMake Error at flashlight/lib/audio/feature/CMakeLists.txt:72 (target_link_libraries):
+  Target "fl_lib_audio" links to:
+
+    FFTW3::fftw3
+
+  but the target was not found.  Possible reasons include:
+
+    * There is a typo in the target name.
+    * A find_package call is missing for an IMPORTED target.
+    * An ALIAS target is missing.
+
+Call Stack (most recent call first):
+  flashlight/lib/audio/CMakeLists.txt:16 (include)
+  flashlight/lib/CMakeLists.txt:37 (include)
+  CMakeLists.txt:125 (include)
+*/
   postInstall = ''
     touch $out/lib/cmake/fftw3/FFTW3LibraryDepends.cmake
   '';
