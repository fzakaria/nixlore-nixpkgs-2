From: "Drew Risinger" <10198051+drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mkl: fix static build
Date: Tue, 28 Mar 2023 01:26:13 +0000
Message-ID: <223471.patch.b0d3c22d75bd@nixpkgs.nixlore.dev>
In-Reply-To: <223471@nixpkgs.nixlore.dev>
References: <223471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223471/commits/b0d3c22d75bd34fc016e2e92aab9f4d8f35b88a1
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Path in the MKL derivation when enableStatic = true was incorrect. It was also missing several pkgconfig config files that might be useful
---
 pkgs/development/libraries/science/math/mkl/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
index d6bc1050c5c5..f4331e283bc9 100644
--- a/pkgs/development/libraries/science/math/mkl/default.nix
+++ b/pkgs/development/libraries/science/math/mkl/default.nix
@@ -142,10 +142,15 @@ in stdenvNoCC.mkDerivation ({
 
     # CMake config
     cp -r opt/intel/oneapi/mkl/${mklVersion}/lib/cmake $out/lib
+
+    # pkgconfig
+    # sdl: library for choosing mkl threading library at runtime
+    install -Dm0644 -t $out/lib/pkgconfig opt/intel/oneapi/mkl/${mklVersion}/lib/pkgconfig/mkl-sdl.pc
+    install -Dm0644 -t $out/lib/pkgconfig opt/intel/oneapi/compiler/${openmpVersion}/lib/pkgconfig/openmp.pc
   '' +
     (if enableStatic then ''
       install -Dm0644 -t $out/lib opt/intel/oneapi/mkl/${mklVersion}/lib/intel64/*.a
-      install -Dm0644 -t $out/lib/pkgconfig opt/intel/oneapi/mkl/${mklVersion}/tools/pkgconfig/*.pc
+      install -Dm0644 -t $out/lib/pkgconfig opt/intel/oneapi/mkl/${mklVersion}/lib/pkgconfig/*static*.pc
     '' else ''
       cp opt/intel/oneapi/mkl/${mklVersion}/lib/intel64/*.so* $out/lib
       install -Dm0644 -t $out/lib/pkgconfig opt/intel/oneapi/mkl/${mklVersion}/lib/pkgconfig/*dynamic*.pc
