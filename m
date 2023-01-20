From: "cidkidnix" <cidkidnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Remove more hacky parts of android
Date: Fri, 20 Jan 2023 17:16:12 +0000
Message-ID: <211799.patch.ca0886b87f29@nixpkgs.nixlore.dev>
In-Reply-To: <211799@nixpkgs.nixlore.dev>
References: <211799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211799/commits/ca0886b87f2948e225434063e1fa2fe203b187be
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gets rid of more hacky ndk linker flags that aren't (easily) changeable,
eg. -z,muldefs

Set LD_FLAGS in stdenv for muldefs since muldefs isn't under the tree of
hardening flags.
---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 4 +---
 pkgs/stdenv/generic/make-derivation.nix              | 8 ++++++++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index d49e95d9c0a4..4b7686e1e880 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -131,9 +131,7 @@ rec {
       echo "-D__ANDROID_API__=${stdenv.targetPlatform.sdkVer}" >> $out/nix-support/cc-cflags
       # Android needs executables linked with -pie since version 5.0
       # Use -fPIC for compilation, and link with -pie if no -shared flag used in ldflags
-      echo "-target ${targetInfo.triple} -fPIC" >> $out/nix-support/cc-cflags
-      echo "-z,noexecstack -z,relro -z,now -z,muldefs" >> $out/nix-support/cc-ldflags
-      echo "-Xclang -mnoexecstack" >> $out/nix-support/cc-cxxflags
+      echo "-target ${targetInfo.triple}" >> $out/nix-support/cc-cflags
       if [ ${targetInfo.triple} == arm-linux-androideabi ]; then
         # https://android.googlesource.com/platform/external/android-cmake/+/refs/heads/cmake-master-dev/android.toolchain.cmake
         echo "--fix-cortex-a8" >> $out/nix-support/cc-ldflags
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 510537aac9f3..70fbae0a2147 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -430,6 +430,14 @@ else let
         "/bin/sh"
       ];
       __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
+    } // lib.optionalAttrs (stdenv.targetPlatform.useAndroidPrebuilt) {
+      # NOTE(@cidkidnix):
+      # muldefs isn't a hardening flag, so we set it here on android since
+      # bionic still needs it
+      LD_FLAGS = "-z,muldefs $LD_FLAGS";
+      # Same thing with CXXFLAGS
+      # -Xclang and -mnoexecstack aren't really widely used like this in nixpkgs
+      CXXFLAGS = "-Xclang -mnoexecstack $CXXFLAGS";
     };
 
   validity = checkMeta { inherit meta attrs; };
