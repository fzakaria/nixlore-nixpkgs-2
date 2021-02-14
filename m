From: "s1341" <s1341@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] really working c++ and libtool
Date: Sun, 14 Feb 2021 14:59:09 +0000
Message-ID: <113122.patch.78ab4ae1145a@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122/commits/78ab4ae1145af32bd6b1332b33062587d9aa0c88
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index 46eb28960bd2..1926b8e12f2f 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -49,7 +49,7 @@ let
   targetInfo = ndkInfoFun stdenv.targetPlatform;
 
   sdkVer = stdenv.targetPlatform.sdkVer;
-  prefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");
+  prefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config);
 in
 
 rec {
@@ -78,6 +78,14 @@ rec {
       cp $out/sysroot/usr/lib/${targetInfo.triple}/${sdkVer}/*.o $out/lib/
 
       cp -r $out/${targetInfo.triple}/bin/* $out/bin
+      for f in $out/bin/${targetInfo.triple}*; do
+        cp $f ''${f/${targetInfo.triple}/${prefix}}
+      done
+      rm $out/bin/${prefix}-gcc $out/bin/${prefix}-g++
+
+      for f in $out/bin/clang*; do
+        cp $f ''${f/clang/${prefix}-clang}
+      done
       patchShebangs $out/
 
       rm -r $out/lib64
@@ -102,6 +110,7 @@ rec {
       echo "-target ${targetInfo.toolchain}" >> $out/nix-support/cc-cflags
       echo "-resource-dir=$(echo ${androidndk}/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/${hostInfo.double}/lib*/clang/*)" >> $out/nix-support/cc-cflags
       echo "--gcc-toolchain=${androidndk}/libexec/android-sdk/ndk-bundle/toolchains/${targetInfo.toolchain}-${targetInfo.gccVer}/prebuilt/${hostInfo.double}" >> $out/nix-support/cc-cflags
+      echo "-I${binaries}/include -I${binaries}/sysroot/include -I${binaries}/sysroot/usr/include -I${binaries}/sysroot/include/c++/v1" >> $out/nix-support/cc-cflags
       echo "-L${binaries}/lib" >> $out/nix-support/cc-ldflags
     '';
   };
