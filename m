From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] edk2, OVMF: pass every buildFlags element to build
Date: Sun, 13 Dec 2026 20:38:30 +0000
Message-ID: <602013.patch.657c32032eb1@nixpkgs.nixlore.dev>
In-Reply-To: <602013@nixpkgs.nixlore.dev>
References: <602013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602013/commits/657c32032eb18c0769a8ee3a8ce5796c23c809dd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2/package.nix              |  4 ++-
 pkgs/by-name/ov/OVMF-amdsev/package.nix       |  2 +-
 .../ov/OVMF-cloud-hypervisor/package.nix      | 26 +++++++++----------
 pkgs/by-name/ov/OVMF-inteltdx/package.nix     |  2 +-
 pkgs/by-name/ov/OVMF/package.nix              | 26 +++++++++----------
 5 files changed, 31 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 9803d569027e..816302041154 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -219,7 +219,9 @@ stdenv.mkDerivation (finalAttrs: {
 
           buildPhase = ''
             runHook preBuild
-            build -a ${targetArch} -b ${attrs.buildConfig or "RELEASE"} -t ${buildType} -p ${projectDscPath} -n $NIX_BUILD_CORES $buildFlags
+            local -a flagsArray=()
+            concatTo flagsArray buildFlags buildFlagsArray
+            build -a ${targetArch} -b ${attrs.buildConfig or "RELEASE"} -t ${buildType} -p ${projectDscPath} -n $NIX_BUILD_CORES "''${flagsArray[@]}"
             runHook postBuild
           '';
 
diff --git a/pkgs/by-name/ov/OVMF-amdsev/package.nix b/pkgs/by-name/ov/OVMF-amdsev/package.nix
index 218a84e6e538..488567dda6cc 100644
--- a/pkgs/by-name/ov/OVMF-amdsev/package.nix
+++ b/pkgs/by-name/ov/OVMF-amdsev/package.nix
@@ -31,7 +31,7 @@ edk2.mkDerivation "OvmfPkg/AmdSev/AmdSevX64.dsc" (finalAttrs: {
     "fortify"
   ];
 
-  buildFlags = lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ];
+  buildFlags = lib.optionals debug [ "-DDEBUG_ON_SERIAL_PORT=TRUE" ];
   buildConfig = if debug then "DEBUG" else "RELEASE";
 
   # The AmdSev platform embeds a grub image, built by the PREBUILD hook
diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
index aa0e71380764..08b9c1038c5b 100644
--- a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
+++ b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
@@ -91,22 +91,22 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
 
   buildFlags =
     # IPv6 has no reason to be disabled.
-    [ "-D NETWORK_IP6_ENABLE=TRUE" ]
-    ++ lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ]
-    ++ lib.optionals sourceDebug [ "-D SOURCE_DEBUG_ENABLE=TRUE" ]
-    ++ lib.optionals secureBoot [ "-D SECURE_BOOT_ENABLE=TRUE" ]
-    ++ lib.optionals systemManagementModeRequired [ "-D SMM_REQUIRE=TRUE" ]
-    ++ lib.optionals fdSize2MB [ "-D FD_SIZE_2MB" ]
-    ++ lib.optionals fdSize4MB [ "-D FD_SIZE_4MB" ]
+    [ "-DNETWORK_IP6_ENABLE=TRUE" ]
+    ++ lib.optionals debug [ "-DDEBUG_ON_SERIAL_PORT=TRUE" ]
+    ++ lib.optionals sourceDebug [ "-DSOURCE_DEBUG_ENABLE=TRUE" ]
+    ++ lib.optionals secureBoot [ "-DSECURE_BOOT_ENABLE=TRUE" ]
+    ++ lib.optionals systemManagementModeRequired [ "-DSMM_REQUIRE=TRUE" ]
+    ++ lib.optionals fdSize2MB [ "-DFD_SIZE_2MB" ]
+    ++ lib.optionals fdSize4MB [ "-DFD_SIZE_4MB" ]
     ++ lib.optionals httpSupport [
-      "-D NETWORK_HTTP_ENABLE=TRUE"
-      "-D NETWORK_HTTP_BOOT_ENABLE=TRUE"
+      "-DNETWORK_HTTP_ENABLE=TRUE"
+      "-DNETWORK_HTTP_BOOT_ENABLE=TRUE"
     ]
-    ++ lib.optionals tlsSupport [ "-D NETWORK_TLS_ENABLE=TRUE" ]
+    ++ lib.optionals tlsSupport [ "-DNETWORK_TLS_ENABLE=TRUE" ]
     ++ lib.optionals tpmSupport [
-      "-D TPM_ENABLE"
-      "-D TPM2_ENABLE"
-      "-D TPM2_CONFIG_ENABLE"
+      "-DTPM_ENABLE"
+      "-DTPM2_ENABLE"
+      "-DTPM2_CONFIG_ENABLE"
     ];
 
   buildConfig = if debug then "DEBUG" else "RELEASE";
diff --git a/pkgs/by-name/ov/OVMF-inteltdx/package.nix b/pkgs/by-name/ov/OVMF-inteltdx/package.nix
index a061aebec071..2871fb88040b 100644
--- a/pkgs/by-name/ov/OVMF-inteltdx/package.nix
+++ b/pkgs/by-name/ov/OVMF-inteltdx/package.nix
@@ -31,7 +31,7 @@ edk2.mkDerivation "OvmfPkg/IntelTdx/IntelTdxX64.dsc" (finalAttrs: {
     "fortify"
   ];
 
-  buildFlags = lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ];
+  buildFlags = lib.optionals debug [ "-DDEBUG_ON_SERIAL_PORT=TRUE" ];
   buildConfig = if debug then "DEBUG" else "RELEASE";
 
   # Only ship the unified firmware image: TDX attests the initial guest
diff --git a/pkgs/by-name/ov/OVMF/package.nix b/pkgs/by-name/ov/OVMF/package.nix
index dc39ab594a1e..30cdfe7c9021 100644
--- a/pkgs/by-name/ov/OVMF/package.nix
+++ b/pkgs/by-name/ov/OVMF/package.nix
@@ -217,22 +217,22 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
 
   buildFlags =
     # IPv6 has no reason to be disabled.
-    [ "-D NETWORK_IP6_ENABLE=TRUE" ]
-    ++ lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ]
-    ++ lib.optionals sourceDebug [ "-D SOURCE_DEBUG_ENABLE=TRUE" ]
-    ++ lib.optionals secureBoot [ "-D SECURE_BOOT_ENABLE=TRUE" ]
-    ++ lib.optionals systemManagementModeRequired [ "-D SMM_REQUIRE=TRUE" ]
-    ++ lib.optionals fdSize2MB [ "-D FD_SIZE_2MB" ]
-    ++ lib.optionals fdSize4MB [ "-D FD_SIZE_4MB" ]
+    [ "-DNETWORK_IP6_ENABLE=TRUE" ]
+    ++ lib.optionals debug [ "-DDEBUG_ON_SERIAL_PORT=TRUE" ]
+    ++ lib.optionals sourceDebug [ "-DSOURCE_DEBUG_ENABLE=TRUE" ]
+    ++ lib.optionals secureBoot [ "-DSECURE_BOOT_ENABLE=TRUE" ]
+    ++ lib.optionals systemManagementModeRequired [ "-DSMM_REQUIRE=TRUE" ]
+    ++ lib.optionals fdSize2MB [ "-DFD_SIZE_2MB" ]
+    ++ lib.optionals fdSize4MB [ "-DFD_SIZE_4MB" ]
     ++ lib.optionals httpSupport [
-      "-D NETWORK_HTTP_ENABLE=TRUE"
-      "-D NETWORK_HTTP_BOOT_ENABLE=TRUE"
+      "-DNETWORK_HTTP_ENABLE=TRUE"
+      "-DNETWORK_HTTP_BOOT_ENABLE=TRUE"
     ]
-    ++ lib.optionals tlsSupport [ "-D NETWORK_TLS_ENABLE=TRUE" ]
+    ++ lib.optionals tlsSupport [ "-DNETWORK_TLS_ENABLE=TRUE" ]
     ++ lib.optionals tpmSupport [
-      "-D TPM_ENABLE"
-      "-D TPM2_ENABLE"
-      "-D TPM2_CONFIG_ENABLE"
+      "-DTPM_ENABLE"
+      "-DTPM2_ENABLE"
+      "-DTPM2_CONFIG_ENABLE"
     ];
 
   buildConfig = if debug then "DEBUG" else "RELEASE";
