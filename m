From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/61] fftw fix
Date: Mon, 30 Jan 2023 10:02:27 +0000
Message-ID: <213532.patch.53559161e9c0@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/53559161e9c030c726fe37e33c1452e374ec4515
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fftw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index 31439168feb9..d480a45deb1d 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -58,10 +58,10 @@ stdenv.mkDerivation rec {
     # doc generation causes Fortran wrapper generation which hard-codes gcc
     ++ optional (!withDoc) "--disable-doc";
 
-  # fix $dev/lib/cmake/fftw3/FFTW3Config.cmake
+  # fix $out/lib/cmake/fftw3/FFTW3Config.cmake
   # include ("${CMAKE_CURRENT_LIST_DIR}/FFTW3LibraryDepends.cmake")
   postInstall = ''
-    touch $dev/lib/cmake/fftw3/FFTW3LibraryDepends.cmake
+    touch $out/lib/cmake/fftw3/FFTW3LibraryDepends.cmake
   '';
 
   enableParallelBuilding = true;
