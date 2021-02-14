From: "s1341" <s1341@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] android_prebuilt: fix review comments; fix transitive library dependencies
Date: Sun, 14 Feb 2021 14:59:11 +0000
Message-ID: <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122/commits/a5d373dee7bec3111ec035c0a91805eb2d07a74f
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../androidndk-pkgs/androidndk-pkgs.nix       | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index e40f80490281..7ae97808b6ae 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -49,13 +49,17 @@ let
   targetInfo = ndkInfoFun stdenv.targetPlatform;
 
   sdkVer = stdenv.targetPlatform.sdkVer;
-  prefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config);
+
+  # targetInfo.triple is what Google thinks the toolchain should be, this is a little
+  # different from what we use. We make it four parts to conform with the existing
+  # standard more properly.
+  targetConfig = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config);
 in
 
 rec {
   # Misc tools
   binaries = stdenv.mkDerivation {
-    pname = "ndk-toolchain";
+    pname = "${targetConfig}-ndk-toolchain";
     inherit (androidndk) version;
     isClang = true; # clang based cc, but bintools ld
     nativeBuildInputs = [ makeWrapper python autoPatchelfHook ];
@@ -80,18 +84,22 @@ rec {
 
       ln -s $out/toolchain/bin $out/bin
       ln -s $out/toolchain/${targetInfo.triple}/bin/* $out/bin/
-      for f in $out/bin/${targetInfo.triple}*; do
-        ln -s $f ''${f/${targetInfo.triple}/${prefix}}
+      for f in $out/bin/${targetInfo.triple}-*; do
+        ln -s $f ''${f/${targetInfo.triple}-/${targetConfig}-}
       done
       for f in `find $out/toolchain -type d -name ${targetInfo.triple}`; do
-        ln -s $f ''${f/${targetInfo.triple}/${prefix}}
+        ln -s $f ''${f/${targetInfo.triple}/${targetConfig}}
       done
-      rm $out/bin/${prefix}-gcc $out/bin/${prefix}-g++ 
 
-      
+      # get rid of gcc and g++, otherwise wrapCCWith will use them instead of clang
+      rm $out/bin/${targetConfig}-gcc $out/bin/${targetConfig}-g++
 
-      patchShebangs $out/bin
+      # ld doesn't properly include transitive library dependencies. Let's use gold
+      # instead
+      rm $out/bin/${targetConfig}-ld
+      ln -s $out/bin/${targetConfig}-ld.gold $out/bin/${targetConfig}-ld
 
+      patchShebangs $out/bin
     '';
   };
 
@@ -108,13 +116,10 @@ rec {
     bintools = binutils;
     libc = targetAndroidndkPkgs.libraries;
     extraBuildCommands = ''
-      echo "NIX_SUPPORT": $out/nix-support
       echo "-D__ANDROID_API__=${stdenv.targetPlatform.sdkVer}" >> $out/nix-support/cc-cflags
-      echo "-target ${targetInfo.toolchain}" >> $out/nix-support/cc-cflags
       echo "-resource-dir=$(echo ${androidndk}/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/${hostInfo.double}/lib*/clang/*)" >> $out/nix-support/cc-cflags
       echo "--gcc-toolchain=${androidndk}/libexec/android-sdk/ndk-bundle/toolchains/${targetInfo.toolchain}-${targetInfo.gccVer}/prebuilt/${hostInfo.double}" >> $out/nix-support/cc-cflags
-      #echo "-I${binaries}/include -I${binaries}/sysroot/include -I${binaries}/sysroot/usr/include -I${binaries}/sysroot/include/c++/v1" >> $out/nix-support/cc-cflags
-      echo "-L${binaries}/lib" >> $out/nix-support/cc-ldflags
+      echo "-fuse-ld=$out/bin/${targetConfig}-ld.gold -L${binaries}/lib" >> $out/nix-support/cc-ldflags
     '';
   };
 
