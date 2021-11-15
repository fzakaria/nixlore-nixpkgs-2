From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] sgx-sdk: use install(5)
Date: Mon, 15 Nov 2021 01:21:17 +0000
Message-ID: <146058.patch.0a23f360eeb4@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058/commits/0a23f360eeb49f65c6264a45d88a03982b8d1c30
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 35 ++++++++++------------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index badd31d39837..bc283e1a16b5 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -41,9 +41,9 @@ stdenv.mkDerivation rec {
     ln -s "$src/external/epid-sdk/ext/ipp/include/sgx_ippcp.h" \
           'external/ippcp_internal/inc/sgx_ippcp.h'
 
-    patchShebangs ./linux/installer/bin/build-installpkg.sh \
-      ./linux/installer/common/sdk/createTarball.sh \
-      ./linux/installer/common/sdk/install.sh
+    patchShebangs linux/installer/bin/build-installpkg.sh \
+      linux/installer/common/sdk/createTarball.sh \
+      linux/installer/common/sdk/install.sh
   '';
 
   # We need `cmake` as a build input but don't use it to kick off the build phase
@@ -97,34 +97,29 @@ stdenv.mkDerivation rec {
     ''
       pushd 'external/ippcp_internal'
 
-      mkdir -p lib/linux/intel64/no_mitigation
-      cp ${ipp-crypto-no_mitigation}/lib/intel64/libippcp.a lib/linux/intel64/no_mitigation
-      chmod a+w lib/linux/intel64/no_mitigation/libippcp.a
-      cp ${ipp-crypto-no_mitigation}/include/* ./inc
+      install ${ipp-crypto-no_mitigation}/include/* inc/
 
-      mkdir -p lib/linux/intel64/cve_2020_0551_load
-      cp ${ipp-crypto-cve_2020_0551_load}/lib/intel64/libippcp.a lib/linux/intel64/cve_2020_0551_load
-      chmod a+w lib/linux/intel64/cve_2020_0551_load/libippcp.a
+      install -D -m a+rw ${ipp-crypto-no_mitigation}/lib/intel64/libippcp.a \
+        lib/linux/intel64/no_mitigation/libippcp.a
+      install -D -m a+rw ${ipp-crypto-cve_2020_0551_load}/lib/intel64/libippcp.a \
+        lib/linux/intel64/cve_2020_0551_load/libippcp.a
+      install -D -m a+rw ${ipp-crypto-cve_2020_0551_cf}/lib/intel64/libippcp.a \
+        lib/linux/intel64/cve_2020_0551_cf/libippcp.a
 
-      mkdir -p lib/linux/intel64/cve_2020_0551_cf
-      cp ${ipp-crypto-cve_2020_0551_cf}/lib/intel64/libippcp.a lib/linux/intel64/cve_2020_0551_cf
-      chmod a+w lib/linux/intel64/cve_2020_0551_cf/libippcp.a
+      rm inc/ippcp.h
+      patch ${ipp-crypto-no_mitigation}/include/ippcp.h -i inc/ippcp20u3.patch -o inc/ippcp.h
 
-      rm ./inc/ippcp.h
-      patch ${ipp-crypto-no_mitigation}/include/ippcp.h -i ./inc/ippcp20u3.patch -o ./inc/ippcp.h
-
-      mkdir -p license
-      cp ${ipp-crypto-no_mitigation.src}/LICENSE ./license
+      install -D ${ipp-crypto-no_mitigation.src}/LICENSE license/LICENSE
 
       popd
-  '';
+    '';
 
   buildFlags = [
     "sdk_install_pkg"
   ];
 
   postBuild = ''
-    patchShebangs ./linux/installer/bin/sgx_linux_x64_sdk_*.bin
+    patchShebangs linux/installer/bin/sgx_linux_x64_sdk_*.bin
   '';
 
   installPhase = ''
