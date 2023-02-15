From: "HuangYi" <huang@crypto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] have to manually patch rpath reference when cross-compiling on darwin
Date: Wed, 15 Feb 2023 07:29:41 +0000
Message-ID: <216450.patch.bde2e484828a@nixpkgs.nixlore.dev>
In-Reply-To: <216450@nixpkgs.nixlore.dev>
References: <216450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216450/commits/bde2e484828ad09ae665074b366053997e1e809a
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rocksdb/default.nix |  2 ++
 pkgs/development/libraries/snappy/default.nix  | 10 +++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index 98caeae2567a..b42fe69fe100 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -90,6 +90,8 @@ stdenv.mkDerivation rec {
       substituteInPlace "$out"/lib/pkgconfig/rocksdb.pc \
         --replace '="''${prefix}//' '="/'
     fi
+  '' + lib.optionalString stdenv.isDarwin ''
+    ${stdenv.cc.targetPrefix}install_name_tool -change "@rpath/librocksdb.7.dylib" "$out/lib/librocksdb.7.dylib" $out/lib/librocksdb.dylib
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/snappy/default.nix b/pkgs/development/libraries/snappy/default.nix
index 7d70c500dfac..e11dbd26b213 100644
--- a/pkgs/development/libraries/snappy/default.nix
+++ b/pkgs/development/libraries/snappy/default.nix
@@ -1,4 +1,7 @@
-{ lib, stdenv, fetchFromGitHub, cmake
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
 , fetchpatch
 , static ? stdenv.hostPlatform.isStatic
 }:
@@ -54,6 +57,11 @@ stdenv.mkDerivation rec {
     EOF
   '';
 
+  # need to manually fixup when cross-compiling on darwin
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    ${stdenv.cc.targetPrefix}install_name_tool -change "@rpath/libsnappy.1.dylib" "$out/lib/libsnappy.1.dylib" $out/lib/libsnappy.dylib
+  '';
+
   #checkTarget = "test";
 
   # requires gbenchmark and gtest but it also installs them out $dev
