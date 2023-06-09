From: "Sylvain Bellemare" <sbellem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade sgx-sdk and sgx-psw to v2.19
Date: Fri, 09 Jun 2023 09:15:46 +0000
Message-ID: <236815.patch.3eaaa55ac9c6@nixpkgs.nixlore.dev>
In-Reply-To: <236815@nixpkgs.nixlore.dev>
References: <236815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236815/commits/3eaaa55ac9c6d7c0c913217ff85c2bf7a8a337f0
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx/psw/default.nix     |  6 +++---
 pkgs/os-specific/linux/sgx/samples/default.nix |  2 ++
 pkgs/os-specific/linux/sgx/sdk/default.nix     | 11 ++++++++---
 3 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
index 4a5e50d9c6ab..5fa286d4fe7f 100644
--- a/pkgs/os-specific/linux/sgx/psw/default.nix
+++ b/pkgs/os-specific/linux/sgx/psw/default.nix
@@ -25,14 +25,14 @@ stdenv.mkDerivation rec {
     let
       ae.prebuilt = fetchurl {
         url = "https://download.01.org/intel-sgx/sgx-linux/${versionTag}/prebuilt_ae_${versionTag}.tar.gz";
-        hash = "sha256-JriA9UGYFkAPuCtRizk8RMM1YOYGR/eO9ILnx47A40s=";
+        hash = "sha256-IckW4p1XWkWCDCErXyTtnKYKeAUaCrp5iAMsRBMjLX0=";
       };
       dcap = rec {
-        version = "1.13";
+        version = "1.16";
         filename = "prebuilt_dcap_${version}.tar.gz";
         prebuilt = fetchurl {
           url = "https://download.01.org/intel-sgx/sgx-dcap/${version}/linux/${filename}";
-          hash = "sha256-0kD6hxN8qZ/7/H99aboQx7Qg7ewmYPEexoU6nqczAik=";
+          hash = "sha256-LBOglLkn/IX6J4bOUJl9ipKjgENjpy5n8Zhc60CTLFA=";
         };
       };
     in
diff --git a/pkgs/os-specific/linux/sgx/samples/default.nix b/pkgs/os-specific/linux/sgx/samples/default.nix
index 2afd62de75d4..7bebc0965c8d 100644
--- a/pkgs/os-specific/linux/sgx/samples/default.nix
+++ b/pkgs/os-specific/linux/sgx/samples/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , makeWrapper
+, openssl
 , sgx-sdk
 , sgx-psw
 , which
@@ -23,6 +24,7 @@ let
 
     buildInputs = [
       sgx-sdk
+      openssl
     ];
 
     # The samples don't have proper support for parallel building
diff --git a/pkgs/os-specific/linux/sgx/sdk/default.nix b/pkgs/os-specific/linux/sgx/sdk/default.nix
index 053aaecbcbb7..8f22fee29978 100644
--- a/pkgs/os-specific/linux/sgx/sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx/sdk/default.nix
@@ -29,15 +29,15 @@
 stdenv.mkDerivation rec {
   pname = "sgx-sdk";
   # Version as given in se_version.h
-  version = "2.16.100.4";
+  version = "2.19.100.3";
   # Version as used in the Git tag
-  versionTag = "2.16";
+  versionTag = "2.19";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "linux-sgx";
     rev = "sgx_${versionTag}";
-    hash = "sha256-qgXuJJWiqmcU11umCsE3DnlK4VryuTDAsNf53YPw6UY=";
+    hash = "sha256-6UGcY3evRIDtkjYB1kJWs5HaLFksBw0m+8vyC/nPttc=";
     fetchSubmodules = true;
   };
 
@@ -128,6 +128,8 @@ stdenv.mkDerivation rec {
       install -D ${ipp-crypto-no_mitigation.src}/LICENSE license/LICENSE
 
       popd
+
+      sh external/sgx-emm/create_symlink.sh
     '';
 
   buildFlags = [
@@ -164,6 +166,7 @@ stdenv.mkDerivation rec {
 
     # Move `lib64` to `lib` and symlink `lib64`
     mv $installDir/lib64 lib
+    ln -sf $out/lib/libsgx_urts.so lib/libsgx_urts.so.2
     ln -s lib/ lib64
 
     mv $installDir/include/ .
@@ -217,6 +220,8 @@ stdenv.mkDerivation rec {
     echo "Fixing SGX_SDK default in samples"
     substituteInPlace $out/share/SampleCode/LocalAttestation/buildenv.mk \
       --replace '/opt/intel/sgxsdk' "$out"
+    substituteInPlace $out/share/SampleCode/SampleAttestedTLS/sgxenv.mk \
+      --replace '/opt/intel/sgxsdk' "$out"
     for file in $out/share/SampleCode/*/Makefile; do
       substituteInPlace $file \
         --replace '/opt/intel/sgxsdk' "$out"
