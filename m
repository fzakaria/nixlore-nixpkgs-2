From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_x11: 510.68.02 -> 515.43.04
Date: Mon, 30 May 2022 06:36:12 +0000
Message-ID: <175435.patch.66674b451faa@nixpkgs.nixlore.dev>
In-Reply-To: <175435@nixpkgs.nixlore.dev>
References: <175435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175435/commits/66674b451faa62c0b9553bc227eadbaca0e195ef
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvidia now publishes their kernel sources as an open project. Build the
modules from these sources when available.
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh  | 34 ++++++++++++-------
 pkgs/os-specific/linux/nvidia-x11/default.nix |  9 ++---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 34 ++++++++++++++-----
 3 files changed, 53 insertions(+), 24 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 75eb5d8757be..b0bdd1e34fdc 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -14,13 +14,19 @@ unpackFile() {
 
 buildPhase() {
     if [ -n "$bin" ]; then
-        # Create the module.
-        echo "Building linux driver against kernel: $kernel";
-        cd kernel
-        unset src # used by the nv makefile
-        make $makeFlags -j $NIX_BUILD_CORES module
-
-        cd ..
+        (if [ -n "$openModuleSrc" ]; then
+                cp --reflink=auto --preserve=mode -r $openModuleSrc/{src,Makefile,*.mk} .
+                chmod u+w -R src
+                target=modules
+            else
+                target=module
+                cd kernel
+            fi
+            # Create the module.
+            echo "Building linux driver against kernel: $kernel";
+            unset src # used by the nv makefile
+            make $makeFlags -j $NIX_BUILD_CORES $target
+        )
     fi
 }
 
@@ -133,11 +139,15 @@ installPhase() {
         cp -p libglx*.so* $bin/lib/xorg/modules/extensions
 
         # Install the kernel module.
-        mkdir -p $bin/lib/modules/$kernelVersion/misc
-        for i in $(find ./kernel -name '*.ko'); do
-            nuke-refs $i
-            cp $i $bin/lib/modules/$kernelVersion/misc/
-        done
+        if [ -n "$openModuleSrc" ]; then
+            make $makeFlags -j $NIX_BUILD_CORES modules_install
+        else
+            mkdir -p $bin/lib/modules/$kernelVersion/misc
+            for i in $(find ./kernel -name '*.ko'); do
+                nuke-refs $i
+                cp $i $bin/lib/modules/$kernelVersion/misc/
+            done
+        fi
 
         # Install application profiles.
         if [ "$useProfiles" = "1" ]; then
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 996db7480554..723ad7182f5f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -19,10 +19,11 @@ rec {
   # Policy: use the highest stable version as the default (on our master).
   stable = if stdenv.hostPlatform.system == "x86_64-linux"
     then generic {
-      version = "510.68.02";
-      sha256_64bit = "sha256-vSw0SskrL8ErBgQ1kKT+jU6wzLdNDEk1LwBM8tKZ9MU=";
-      settingsSha256 = "sha256-4TBA/ITpaaBiVDkpj7/Iydei1knRPpruPL4fRrqFAmU=";
-      persistencedSha256 = "sha256-Q1Rk6dAK4pnm6yDK4kmj5Vg4GRbi034C96ypywHYB2I=";
+      version = "515.43.04";
+      sha256_64bit = "sha256-PodaTTUOSyMW8rtdtabIkSLskgzAymQyfToNlwxPPcc=";
+      settingsSha256 = "sha256-j47LtP6FNTPfiXFh9KwXX8vZOQzlytA30ZfW9N5F2PY=";
+      persistencedSha256 = "sha256-hULBy0wnVpLH8I0L6O9/HfgvJURtE2whpXOgN/vb3Wo=";
+      moduleSrcSha256 = "sha256-1bAr5dWZ4jnY3Uo2JaEz/rhw2HuW9LZ5bACmA1VG068=";
     }
     else legacy_390;
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index bc867d8b82b9..d1d688f7514d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -6,6 +6,7 @@
 , settingsVersion ? version
 , persistencedSha256
 , persistencedVersion ? version
+, moduleSrcSha256 ? null
 , useGLVND ? true
 , useProfiles ? true
 , preferGtk2 ? false
@@ -16,8 +17,8 @@
 , broken ? false
 }@args:
 
-{ lib, stdenv, callPackage, pkgs, pkgsi686Linux, fetchurl
-, kernel ? null, perl, nukeReferences, which
+{ lib, stdenv, callPackage, pkgs, pkgsi686Linux, fetchurl, fetchFromGitHub
+, kernel ? null, perl, nukeReferences, which, symlinkJoin
 , # Whether to build the libraries only (i.e. not the kernel module or
   # nvidia-settings).  Used to support 32-bit binaries on 64-bit
   # Linux.
@@ -36,6 +37,8 @@ assert versionOlder version "391" -> sha256_32bit != null;
 assert versionAtLeast version "391" -> stdenv.hostPlatform.system == "x86_64-linux";
 
 let
+  isOpen = versionAtLeast version "515.43.04";
+
   nameSuffix = optionalString (!libsOnly) "-${kernel.version}";
   pkgSuffix = optionalString (versionOlder version "304") "-pkg0";
   i686bundled = versionAtLeast version "391" && !disable32Bit;
@@ -46,7 +49,16 @@ let
     wayland mesa libGL
   ]);
 
-  self = stdenv.mkDerivation {
+  modDir = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+
+  openModuleSrc = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "open-gpu-kernel-modules";
+    rev = version;
+    hash = moduleSrcSha256;
+  };
+
+  self = stdenv.mkDerivation ({
     name = "nvidia-x11-${version}${nameSuffix}";
 
     builder = ./builder.sh;
@@ -64,6 +76,7 @@ let
         }
       else throw "nvidia-x11 does not support platform ${stdenv.hostPlatform.system}";
 
+
     patches = if libsOnly then null else patches;
     inherit prePatch;
     inherit version useGLVND useProfiles;
@@ -81,8 +94,10 @@ let
     makeFlags = optionals (!libsOnly) (kernel.makeFlags ++ [
       "IGNORE_PREEMPT_RT_PRESENCE=1"
       "NV_BUILD_SUPPORTS_HMM=1"
-      "SYSSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
-      "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+      "SYSSRC=${modDir}/source"
+      "SYSOUT=${modDir}/build"
+    ] ++ lib.optionals isOpen [
+      "INSTALL_MOD_PATH=${placeholder "bin"}"
     ]);
 
     hardeningDisable = [ "pic" "format" ];
@@ -95,7 +110,8 @@ let
 
     buildInputs = [ which ];
     nativeBuildInputs = [ perl nukeReferences ]
-      ++ optionals (!libsOnly) kernel.moduleBuildDependencies;
+      ++ optionals (!libsOnly) kernel.moduleBuildDependencies
+      ++ optionals isOpen (with pkgs; [ nettools ]);
 
     disallowedReferences = optional (!libsOnly) [ kernel.dev ];
 
@@ -119,6 +135,8 @@ let
       priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
       inherit broken;
     };
-  };
+  } // lib.optionalAttrs isOpen { inherit openModuleSrc; });
 
-in self
+in
+  assert isOpen -> moduleSrcSha256 != null;
+  self
