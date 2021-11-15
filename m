From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] sgx-sdk: enable parallel building
Date: Mon, 15 Nov 2021 01:21:35 +0000
Message-ID: <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058/commits/6c2369d20f72ed7bcb244296d9a2e73eb349713d
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 2 ++
 pkgs/os-specific/linux/sgx-sdk/samples.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index 7d5c7e3c8f0b..76dc719580c2 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -141,6 +141,8 @@ stdenv.mkDerivation rec {
   buildFlags = [
     "sdk_install_pkg"
   ];
+  
+  enableParallelBuilding = true;
 
   postBuild = ''
     patchShebangs linux/installer/bin/sgx_linux_x64_sdk_${version}.bin
diff --git a/pkgs/os-specific/linux/sgx-sdk/samples.nix b/pkgs/os-specific/linux/sgx-sdk/samples.nix
index 2036a1c5d0d4..91d83d2b2ce2 100644
--- a/pkgs/os-specific/linux/sgx-sdk/samples.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/samples.nix
@@ -12,7 +12,7 @@ let
     buildInputs = [
       sgx-sdk
     ];
-
+    enableParallelBuilding = true;   
     buildFlags = [
       "SGX_MODE=SIM"
     ];
