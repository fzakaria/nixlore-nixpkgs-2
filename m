From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] sgx-sdk: enable parallel building
Date: Sat, 04 Dec 2021 13:30:12 +0000
Message-ID: <148584.patch.dd2001942d47@nixpkgs.nixlore.dev>
In-Reply-To: <148584@nixpkgs.nixlore.dev>
References: <148584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148584/commits/dd2001942d47452e7207f1144d8b59f58ce9d32d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 2 ++
 pkgs/os-specific/linux/sgx-sdk/samples.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index 7d5c7e3c8f0b..cb9d140e4edd 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -142,6 +142,8 @@ stdenv.mkDerivation rec {
     "sdk_install_pkg"
   ];
 
+  enableParallelBuilding = true;
+
   postBuild = ''
     patchShebangs linux/installer/bin/sgx_linux_x64_sdk_${version}.bin
   '';
diff --git a/pkgs/os-specific/linux/sgx-sdk/samples.nix b/pkgs/os-specific/linux/sgx-sdk/samples.nix
index 2036a1c5d0d4..82dbc24568ef 100644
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
