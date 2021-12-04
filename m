From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] sgx-sdk: nits
Date: Sat, 04 Dec 2021 13:30:04 +0000
Message-ID: <148584.patch.91cd6660108d@nixpkgs.nixlore.dev>
In-Reply-To: <148584@nixpkgs.nixlore.dev>
References: <148584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148584/commits/91cd6660108d3ee1d2c98b70726b2531166d39de
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index 28af8a32a646..bb60af622bc4 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -135,10 +135,9 @@ stdenv.mkDerivation rec {
 
     header "Move files created by installer"
 
-    mkdir $out
+    mkdir -p $out/bin
     pushd $out
 
-    mkdir $out/bin
     mv $installDir/bin/sgx-gdb $out/bin
     mkdir $out/bin/x64
     for file in $installDir/bin/x64/*; do
@@ -192,8 +191,7 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     header "Strip sgxsdk prefix"
-    for path in "$out/share/bin/environment" "$out/bin/sgx-gdb"
-    do
+    for path in "$out/share/bin/environment" "$out/bin/sgx-gdb"; do
       substituteInPlace $path --replace "$TMPDIR/sgxsdk" "$out"
     done
 
