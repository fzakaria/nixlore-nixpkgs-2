From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] sgxsdk: add setup hook
Date: Mon, 15 Nov 2021 01:21:28 +0000
Message-ID: <146058.patch.007b606892f7@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058/commits/007b606892f7b738495e8dd1b413a451edc09be9
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 38 +++++-----------------
 1 file changed, 9 insertions(+), 29 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index bb60af622bc4..8c6351fb8ee0 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -21,6 +21,7 @@
 , validatePkgConfig
 , which
 , writeShellScript
+, writeText
 }:
 
 stdenv.mkDerivation rec {
@@ -219,38 +220,9 @@ stdenv.mkDerivation rec {
   doInstallCheck = true;
   installCheckInputs = [ which ];
 
-  # Run the samples as tests in simulation mode.
-  # The following samples are omitted:
-  # - SampleCommonLoader: requires an actual SGX device
-  # - PowerTransition: requires interaction
   installCheckPhase = ''
     runHook preInstallCheck
 
-    header "Building and running SGX samples"
-
-    source $out/share/bin/environment
-
-    TESTDIR=$(mktemp -d)
-    pushd $TESTDIR
-
-    cp -r $out/share/SampleCode/. ./
-
-    for dir in "Cxx11SGXDemo" "LocalAttestation" "SampleEnclave" "SampleEnclavePCL" "SealUnseal" "Switchless"; do
-      pushd "$dir/"
-      make -j $NIX_BUILD_CORES SGX_MODE=SIM
-      ./app || ./bin/app
-      popd
-    done
-
-    pushd "RemoteAttestation"
-    make -j $NIX_BUILD_CORES SGX_MODE=SIM
-    echo "a" | LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/sample_libcrypto ./app
-    popd
-
-    popd
-
-    header "Checking symlink targets"
-
     # Make sure all symlinks are valid
     output=$(find "$out" -type l -exec test ! -e {} \; -print)
     if [[ -n "$output" ]]; then
@@ -262,6 +234,14 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
+  setupHook = writeText "setup-hook.sh" ''
+    sgxsdk() {
+        export SGX_SDK=@out@
+    }
+
+    postHooks+=(sgxsdk)
+  '';
+
   meta = with lib; {
     description = "Intel SGX SDK for Linux built with IPP Crypto Library";
     homepage = "https://github.com/intel/linux-sgx";
