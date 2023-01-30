From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/61] fftw: install cmake file FFTW3LibraryDepends.cmake
Date: Mon, 30 Jan 2023 10:02:26 +0000
Message-ID: <213532.patch.de3fc3aacf29@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/de3fc3aacf29256c9f1c62b34f917a713b01fd42
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fftw/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index e57cbc34fa22..31439168feb9 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -58,6 +58,12 @@ stdenv.mkDerivation rec {
     # doc generation causes Fortran wrapper generation which hard-codes gcc
     ++ optional (!withDoc) "--disable-doc";
 
+  # fix $dev/lib/cmake/fftw3/FFTW3Config.cmake
+  # include ("${CMAKE_CURRENT_LIST_DIR}/FFTW3LibraryDepends.cmake")
+  postInstall = ''
+    touch $dev/lib/cmake/fftw3/FFTW3LibraryDepends.cmake
+  '';
+
   enableParallelBuilding = true;
 
   nativeCheckInputs = [ perl ];
