From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/61] flashlight add opencl
Date: Mon, 30 Jan 2023 10:01:57 +0000
Message-ID: <213532.patch.7b96f5c2de8b@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/7b96f5c2de8b4397ebdc2415dec285e1cf8ceab2
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/flashlight/default.nix           | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
index 22524dabc282..198439d965f1 100644
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -2,13 +2,14 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, pkg-config
 , googletest
 , cereal
 , arrayfire
 , oneDNN
 , mkl
 , mpi
-, pkg-config
+, opencl
 }:
 
 stdenv.mkDerivation rec {
@@ -27,13 +28,14 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    pkg-config
     googletest
     cereal
     arrayfire
     oneDNN
     mkl
     mpi
-    pkg-config
+    opencl
   ];
 
   # workaround for https://github.com/NixOS/nixpkgs/issues/213585
