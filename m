From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] sgx-sdk: use `header` command
Date: Mon, 15 Nov 2021 01:21:21 +0000
Message-ID: <146058.patch.92df329a9876@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058/commits/92df329a98767ead857b9c418f1991c2c58294b1
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index dcbbb115b9c8..8631db4f8d66 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -97,6 +97,8 @@ stdenv.mkDerivation rec {
       };
     in
     ''
+      header "Setting up IPP crypto build artifacts"
+
       pushd 'external/ippcp_internal'
 
       install ${ipp-crypto-no_mitigation}/include/* inc/
@@ -135,10 +137,10 @@ stdenv.mkDerivation rec {
   preFixup = ''
     sgxsdk="$out/sgxsdk"
 
-    echo "Fixing pkg-config files"
+    header "Fixing pkg-config files"
     sed -i "s|prefix=.*|prefix=$sgxsdk|g" $out/sgxsdk/pkgconfig/*.pc
 
-    echo "Patching GDB path in bin/sgx-gdb"
+    header "Patching GDB path in bin/sgx-gdb"
     substituteInPlace "$sgxsdk/bin/sgx-gdb" --replace '/usr/local/bin/gdb' '${gdb}/bin/gdb'
   '';
 
