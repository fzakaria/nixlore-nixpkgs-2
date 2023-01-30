From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/61] flashlight 0.4.0 to 0.3.2 to fix linking errors with arrayfire
Date: Mon, 30 Jan 2023 10:02:01 +0000
Message-ID: <213532.patch.f0e682e1e25b@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/f0e682e1e25b1aaaf69cf0ea7d0fd186cdac6440
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/flashlight/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
index e6c9810e786d..82d66a523d18 100644
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -9,19 +9,26 @@
 , oneDNN
 , mkl
 , mpi
-, cudaPackages
-, opencl ? null # opencl requires special hardware
+, cudaPackages # optional cuda backend
+, opencl ? null # optional opencl backend. opencl requires special hardware
 }:
 
 stdenv.mkDerivation rec {
   pname = "flashlight";
-  version = "0.4.0";
+  /*
+  /nix/store/178vvank67pg2ckr5ic5gmdkm3ri72f3-binutils-2.39/bin/ld: ../../../libflashlight.a(ArrayFireTensor.cpp.o): in function
+  `fl::ArrayFireTensor::ArrayFireTensor(af::array&&, unsigned int)':
+  ArrayFireTensor.cpp:(.text+0x1943): undefined reference to `af::array::array(af::array&&)'
+  */
+  #version = "0.4.0";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "flashlight";
     repo = "flashlight";
     rev = "v${version}";
-    sha256 = "sha256-1RgEBA59SydmwSoNlkaO5lwAwcHlgzI4viSkji8I1U8=";
+    #sha256 = "sha256-1RgEBA59SydmwSoNlkaO5lwAwcHlgzI4viSkji8I1U8="; # 0.4.0
+    sha256 = "sha256-wyMvpL9M7jv2B3K3NYGkgEM31nAPLdT7O955Xf8V3mI=";
   };
 
   nativeBuildInputs = [
