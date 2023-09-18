From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: define default C&C++ versions for compilers
Date: Mon, 18 Sep 2023 22:09:01 +0000
Message-ID: <255979.patch.ec8c7b7516d5@nixpkgs.nixlore.dev>
In-Reply-To: <255979@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979/commits/ec8c7b7516d522a40bfb404999d8ca44f71e4b78
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variables `defaultCStandard` and `defaultCXXStandard` make the
defaults of the `-std` option known to Nix. This knowledge can be
used to decide whether that option must be passed explictly for
packages with specific standard requirements.

Usage is demonstrated in `protobuf` and `grpc`.
---
 pkgs/development/compilers/gcc/default.nix             |  2 ++
 pkgs/development/compilers/llvm/10/clang/default.nix   |  2 ++
 pkgs/development/compilers/llvm/11/clang/default.nix   |  2 ++
 pkgs/development/compilers/llvm/12/clang/default.nix   |  2 ++
 pkgs/development/compilers/llvm/13/clang/default.nix   |  2 ++
 pkgs/development/compilers/llvm/14/clang/default.nix   |  2 ++
 pkgs/development/compilers/llvm/15/clang/default.nix   |  2 ++
 pkgs/development/compilers/llvm/16/clang/default.nix   |  2 ++
 pkgs/development/compilers/llvm/5/clang/default.nix    |  2 ++
 pkgs/development/compilers/llvm/6/clang/default.nix    |  2 ++
 pkgs/development/compilers/llvm/7/clang/default.nix    |  2 ++
 pkgs/development/compilers/llvm/8/clang/default.nix    |  2 ++
 pkgs/development/compilers/llvm/9/clang/default.nix    |  2 ++
 pkgs/development/libraries/grpc/default.nix            | 10 +++-------
 .../libraries/protobuf/generic-v3-cmake.nix            |  2 ++
 15 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index fdc79b575515..7ea26f9d5d1c 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -413,6 +413,8 @@ ${""}          done
   passthru = {
     inherit langC langCC langObjC langObjCpp langAda langFortran langGo langD version;
     isGNU = true;
+    defaultCStandard = if atLeast11 then 17 else if atleast5 then 11 else 89;
+    defaultCxxStandard = if atLeast11 then 17 else if atleast6 then 14 else 98;
   } // lib.optionalAttrs (!atLeast12) {
     hardeningUnsupportedFlags = lib.optionals is48 [ "stackprotector" ] ++ [ "fortify3" ];
   };
diff --git a/pkgs/development/compilers/llvm/10/clang/default.nix b/pkgs/development/compilers/llvm/10/clang/default.nix
index ad4e91304158..a340d1f38217 100644
--- a/pkgs/development/compilers/llvm/10/clang/default.nix
+++ b/pkgs/development/compilers/llvm/10/clang/default.nix
@@ -90,6 +90,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 11;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
index f0d41a3ab734..3d7ca742fd3a 100644
--- a/pkgs/development/compilers/llvm/11/clang/default.nix
+++ b/pkgs/development/compilers/llvm/11/clang/default.nix
@@ -95,6 +95,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 17;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/12/clang/default.nix b/pkgs/development/compilers/llvm/12/clang/default.nix
index 7ecd4efc0837..2d16759bce23 100644
--- a/pkgs/development/compilers/llvm/12/clang/default.nix
+++ b/pkgs/development/compilers/llvm/12/clang/default.nix
@@ -89,6 +89,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 17;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/13/clang/default.nix b/pkgs/development/compilers/llvm/13/clang/default.nix
index a070e64c7ddd..ef8cf3477417 100644
--- a/pkgs/development/compilers/llvm/13/clang/default.nix
+++ b/pkgs/development/compilers/llvm/13/clang/default.nix
@@ -83,6 +83,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 17;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/14/clang/default.nix b/pkgs/development/compilers/llvm/14/clang/default.nix
index 976ff7580ac3..f9f3dec1007f 100644
--- a/pkgs/development/compilers/llvm/14/clang/default.nix
+++ b/pkgs/development/compilers/llvm/14/clang/default.nix
@@ -86,6 +86,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 17;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
index 894db1a4975f..513b344f4e90 100644
--- a/pkgs/development/compilers/llvm/15/clang/default.nix
+++ b/pkgs/development/compilers/llvm/15/clang/default.nix
@@ -97,6 +97,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 17;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/16/clang/default.nix b/pkgs/development/compilers/llvm/16/clang/default.nix
index 2a2656df5fe1..1670b2f6bfc0 100644
--- a/pkgs/development/compilers/llvm/16/clang/default.nix
+++ b/pkgs/development/compilers/llvm/16/clang/default.nix
@@ -92,6 +92,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 17;
+      defaultCxxStandard = 17;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/5/clang/default.nix b/pkgs/development/compilers/llvm/5/clang/default.nix
index 70ffb3e0dd19..e10588827e84 100644
--- a/pkgs/development/compilers/llvm/5/clang/default.nix
+++ b/pkgs/development/compilers/llvm/5/clang/default.nix
@@ -84,6 +84,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 11;
+      defaultCxxStandard = 98;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/6/clang/default.nix b/pkgs/development/compilers/llvm/6/clang/default.nix
index bc69f1c99cf4..5ec7a7df4eb2 100644
--- a/pkgs/development/compilers/llvm/6/clang/default.nix
+++ b/pkgs/development/compilers/llvm/6/clang/default.nix
@@ -84,6 +84,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 11;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/7/clang/default.nix b/pkgs/development/compilers/llvm/7/clang/default.nix
index 136a69e72161..f2ecb47cf283 100644
--- a/pkgs/development/compilers/llvm/7/clang/default.nix
+++ b/pkgs/development/compilers/llvm/7/clang/default.nix
@@ -96,6 +96,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 11;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/8/clang/default.nix b/pkgs/development/compilers/llvm/8/clang/default.nix
index 994f9bd967c4..5737390b8b63 100644
--- a/pkgs/development/compilers/llvm/8/clang/default.nix
+++ b/pkgs/development/compilers/llvm/8/clang/default.nix
@@ -102,6 +102,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 11;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/compilers/llvm/9/clang/default.nix b/pkgs/development/compilers/llvm/9/clang/default.nix
index 75814fc11c48..fece176b3656 100644
--- a/pkgs/development/compilers/llvm/9/clang/default.nix
+++ b/pkgs/development/compilers/llvm/9/clang/default.nix
@@ -97,6 +97,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      defaultCStandard = 11;
+      defaultCxxStandard = 14;
       hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
index 77bba280df96..c1c6649c8565 100644
--- a/pkgs/development/libraries/grpc/default.nix
+++ b/pkgs/development/libraries/grpc/default.nix
@@ -70,14 +70,10 @@ stdenv.mkDerivation rec {
   # problematic, because the compatibility types in abseil will have different
   # interface definitions than the ones used for building abseil itself.
   # [1] https://github.com/grpc/grpc/blob/v1.57.0/CMakeLists.txt#L239-L243
-  ++ (let
-    defaultCxxIsOlderThan17 =
-      (stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.cc.version "16.0")
-       || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.cc.version "11.0");
-    in lib.optionals (stdenv.hostPlatform.isDarwin && defaultCxxIsOlderThan17)
-  [
+  # TODO: Patching that line out would be a better solution.
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.cc.cc.defaultCxxStandard >= 17) [
     "-DCMAKE_CXX_STANDARD=17"
-  ]);
+  ];
 
   # CMake creates a build directory by default, this conflicts with the
   # basel BUILD file on case-insensitive filesystems.
diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
index 384d2d0decb4..a46e834c8aab 100644
--- a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
@@ -80,6 +80,8 @@ let
       "-Dprotobuf_ABSL_PROVIDER=package"
     ] ++ lib.optionals (!stdenv.targetPlatform.isStatic) [
       "-Dprotobuf_BUILD_SHARED_LIBS=ON"
+    ] ++ lib.optionals (stdenv.cc.cc.defaultCxxStandard < 14) [
+      "-DCMAKE_CXX_STANDARD=14"
     ]
     # Tests fail to build on 32-bit platforms; fixed in 3.22
     # https://github.com/protocolbuffers/protobuf/issues/10418
