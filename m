From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] sgx-sdk: fix sgx-gdb
Date: Mon, 15 Nov 2021 01:21:20 +0000
Message-ID: <146058.patch.a3b69162e9ea@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058/commits/a3b69162e9eab04801d428a0b306b9f98f00d01e
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index 013d7b06eb68..dcbbb115b9c8 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -7,6 +7,7 @@
 , binutils
 , cmake
 , file
+, gdb
 , git
 , libtool
 , nasm
@@ -132,8 +133,13 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
+    sgxsdk="$out/sgxsdk"
+
     echo "Fixing pkg-config files"
-    sed -i "s|prefix=.*|prefix=$out/sgxsdk|g" $out/sgxsdk/pkgconfig/*.pc
+    sed -i "s|prefix=.*|prefix=$sgxsdk|g" $out/sgxsdk/pkgconfig/*.pc
+
+    echo "Patching GDB path in bin/sgx-gdb"
+    substituteInPlace "$sgxsdk/bin/sgx-gdb" --replace '/usr/local/bin/gdb' '${gdb}/bin/gdb'
   '';
 
   doInstallCheck = true;
