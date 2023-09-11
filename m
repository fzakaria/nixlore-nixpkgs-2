From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] fixup x265 build
Date: Mon, 11 Sep 2023 23:41:29 +0000
Message-ID: <254641.patch.b682f42f92d7@nixpkgs.nixlore.dev>
In-Reply-To: <254641@nixpkgs.nixlore.dev>
References: <254641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254641/commits/b682f42f92d7c1034cbf38d5f57f0b6ee42d25da
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x265/default.nix | 22 ++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index 5c3b3ce4952c..7ce3be6f9756 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -94,18 +94,11 @@ stdenv.mkDerivation rec {
     "-DENABLE_ALTIVEC=OFF" # https://bitbucket.org/multicoreware/x265_git/issues/320/fail-to-build-on-power8-le
   ];
 
-  preConfigure = ''
-    cmake -B build-10bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags
-    cmake -B build-12bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags -DMAIN12=ON
-  '';
-
   # Builds 10bits and 12bits static libs on the side if multi bit-depth is wanted
   # (we are in x265_<version>/source/build)
-  preBuild = lib.optionalString multibitdepthSupport ''
-    make -C ../build-10bits -j $NIX_BUILD_CORES
-    make -C ../build-12bits -j $NIX_BUILD_CORES
-    ln -s ../build-10bits/libx265.a ./libx265-10.a
-    ln -s ../build-12bits/libx265.a ./libx265-12.a
+  preConfigure = lib.optionalString multibitdepthSupport ''
+    cmake -B build-10bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags
+    cmake -B build-12bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags -DMAIN12=ON
     cmakeFlagsArray+=(
       -DEXTRA_LIB="x265-10.a;x265-12.a"
       -DEXTRA_LINK_FLAGS=-L.
@@ -115,7 +108,7 @@ stdenv.mkDerivation rec {
   '' + ''
     cmakeFlagsArray+=(
       -DGIT_ARCHETYPE=1 # https://bugs.gentoo.org/814116
-      ${mkFlag stdenv.hostPlatform.isStatic "ENABLE_SHARED"}
+      ${mkFlag (!stdenv.hostPlatform.isStatic) "ENABLE_SHARED"}
       -DHIGH_BIT_DEPTH=OFF
       -DENABLE_HDR10_PLUS=ON
       ${mkFlag (isCross && stdenv.hostPlatform.isAarch) "CROSS_COMPILE_ARM"}
@@ -124,6 +117,13 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  preBuild = ''
+    make -C ../build-10bits -j $NIX_BUILD_CORES
+    make -C ../build-12bits -j $NIX_BUILD_CORES
+    ln -s ../build-10bits/libx265.a ./libx265-10.a
+    ln -s ../build-12bits/libx265.a ./libx265-12.a
+  '';
+
   doCheck = unittestsSupport;
   checkPhase = ''
     runHook preCheck
