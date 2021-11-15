From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] sgx-sdk: fix pkg-config files
Date: Mon, 15 Nov 2021 01:21:19 +0000
Message-ID: <146058.patch.141e8153fbf3@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058/commits/141e8153fbf325bade994682e3aa210a701371de
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index 4771aa8796c1..013d7b06eb68 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -17,6 +17,7 @@
 , perl
 , python3
 , texinfo
+, validatePkgConfig
 , which
 , writeShellScript
 }:
@@ -65,6 +66,7 @@ stdenv.mkDerivation rec {
     perl
     python3
     texinfo
+    validatePkgConfig
   ];
 
   buildInputs = [
@@ -129,6 +131,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  preFixup = ''
+    echo "Fixing pkg-config files"
+    sed -i "s|prefix=.*|prefix=$out/sgxsdk|g" $out/sgxsdk/pkgconfig/*.pc
+  '';
+
   doInstallCheck = true;
   installCheckInputs = [ which ];
   installCheckPhase = ''
