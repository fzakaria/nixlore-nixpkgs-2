From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/61] fftw: fix cmake package version
Date: Mon, 30 Jan 2023 10:02:33 +0000
Message-ID: <213532.patch.0728587264af@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/0728587264af1fa18063a4cb4c5f92021c011861
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fftw/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index 7fb6ff2abf4d..f3a3b96de95a 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -31,12 +31,18 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-VskyVJhSzdz6/as4ILAgDHdCZ1vpIXnlnmIVs0DiZGc=";
   };
 
+  # fix package version in cmake files
+  # https://github.com/FFTW/fftw3/issues/130#issuecomment-1409884653
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace "set (FFTW_VERSION 3.3.9)" "set (FFTW_VERSION 3.3.10)"
+  '';
+
   outputs = [ "out" "dev" ];
   outputBin = "dev"; # fftw-wisdom
 
   nativeBuildInputs = [
     gfortran
-    # build with cmake to generate FFTW3LibraryDepends.cmake https://github.com/FFTW/fftw3/issues/130
     cmake
   ];
 
