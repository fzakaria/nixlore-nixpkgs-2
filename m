From: "s1341" <s1341@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] android_prebuilt: finally working under all conditions
Date: Sun, 14 Feb 2021 14:59:10 +0000
Message-ID: <113122.patch.ba810b2d7b7d@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122/commits/ba810b2d7b7dc4d0d75699b6097eed412b7824c6
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../androidndk-pkgs/androidndk-pkgs.nix       | 35 ++++++++++---------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index 1926b8e12f2f..e40f80490281 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -68,27 +68,30 @@ rec {
     dontPatch = true;
     autoPatchelfIgnoreMissingDeps = true;
     installPhase = ''
-      mkdir -p $out/
-      ${androidndk}/libexec/android-sdk/ndk-bundle/build/tools/make-standalone-toolchain.sh --arch=${targetInfo.arch} --install-dir=$out/ --platform=${sdkVer} --force
-      cp $out/sysroot/usr/lib/${targetInfo.triple}/*.so $out/lib/
-      cp $out/sysroot/usr/lib/${targetInfo.triple}/*.a $out/lib/
+      ${androidndk}/libexec/android-sdk/ndk-bundle/build/tools/make-standalone-toolchain.sh --arch=${targetInfo.arch} --install-dir=$out/toolchain --platform=${sdkVer} --force
+      ln -vfs $out/toolchain/sysroot/usr/lib $out/lib
+      ln -s $out/toolchain/sysroot/usr/lib/${targetInfo.triple}/*.so $out/lib/
+      ln -s $out/toolchain/sysroot/usr/lib/${targetInfo.triple}/*.a $out/lib/
       chmod +w $out/lib/*
-      cp $out/sysroot/usr/lib/${targetInfo.triple}/${sdkVer}/*.so $out/lib/
-      cp $out/sysroot/usr/lib/${targetInfo.triple}/${sdkVer}/*.a $out/lib/
-      cp $out/sysroot/usr/lib/${targetInfo.triple}/${sdkVer}/*.o $out/lib/
+      ln -s $out/toolchain/sysroot/usr/lib/${targetInfo.triple}/${sdkVer}/*.so $out/lib/
+      ln -s $out/toolchain/sysroot/usr/lib/${targetInfo.triple}/${sdkVer}/*.o $out/lib/
 
-      cp -r $out/${targetInfo.triple}/bin/* $out/bin
+      echo "INPUT(-lc++_static)" > $out/lib/libc++.a
+
+      ln -s $out/toolchain/bin $out/bin
+      ln -s $out/toolchain/${targetInfo.triple}/bin/* $out/bin/
       for f in $out/bin/${targetInfo.triple}*; do
-        cp $f ''${f/${targetInfo.triple}/${prefix}}
+        ln -s $f ''${f/${targetInfo.triple}/${prefix}}
       done
-      rm $out/bin/${prefix}-gcc $out/bin/${prefix}-g++
-
-      for f in $out/bin/clang*; do
-        cp $f ''${f/clang/${prefix}-clang}
+      for f in `find $out/toolchain -type d -name ${targetInfo.triple}`; do
+        ln -s $f ''${f/${targetInfo.triple}/${prefix}}
       done
-      patchShebangs $out/
+      rm $out/bin/${prefix}-gcc $out/bin/${prefix}-g++ 
+
+      
+
+      patchShebangs $out/bin
 
-      rm -r $out/lib64
     '';
   };
 
@@ -110,7 +113,7 @@ rec {
       echo "-target ${targetInfo.toolchain}" >> $out/nix-support/cc-cflags
       echo "-resource-dir=$(echo ${androidndk}/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/${hostInfo.double}/lib*/clang/*)" >> $out/nix-support/cc-cflags
       echo "--gcc-toolchain=${androidndk}/libexec/android-sdk/ndk-bundle/toolchains/${targetInfo.toolchain}-${targetInfo.gccVer}/prebuilt/${hostInfo.double}" >> $out/nix-support/cc-cflags
-      echo "-I${binaries}/include -I${binaries}/sysroot/include -I${binaries}/sysroot/usr/include -I${binaries}/sysroot/include/c++/v1" >> $out/nix-support/cc-cflags
+      #echo "-I${binaries}/include -I${binaries}/sysroot/include -I${binaries}/sysroot/usr/include -I${binaries}/sysroot/include/c++/v1" >> $out/nix-support/cc-cflags
       echo "-L${binaries}/lib" >> $out/nix-support/cc-ldflags
     '';
   };
