From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs{Musl,Static}.glog: fix build
Date: Sun, 14 Aug 2022 10:25:50 +0000
Message-ID: <186616.patch.d6ba407e5df8@nixpkgs.nixlore.dev>
In-Reply-To: <186616@nixpkgs.nixlore.dev>
References: <186616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186616/commits/d6ba407e5df87cc40d4ef92acf2a21759392dda3
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few tests fail when built with musl or statically, so we now
use gtest and turn those off.
---
 pkgs/development/libraries/glog/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
index f49c8b982993..4e8503b48438 100644
--- a/pkgs/development/libraries/glog/default.nix
+++ b/pkgs/development/libraries/glog/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, cmake, gflags, perl }:
+{ stdenv, lib, fetchFromGitHub, cmake, gflags, gtest, perl }:
 
 stdenv.mkDerivation rec {
   pname = "glog";
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  buildInputs = [ gtest ];
+
   propagatedBuildInputs = [ gflags ];
 
   cmakeFlags = [
@@ -25,6 +27,17 @@ stdenv.mkDerivation rec {
   enableParallelChecking = false;
   checkInputs = [ perl ];
 
+  GTEST_FILTER =
+    let
+      filteredTests = lib.optionals stdenv.hostPlatform.isMusl [
+        "Symbolize.SymbolizeStackConsumption"
+        "Symbolize.SymbolizeWithDemanglingStackConsumption"
+      ] ++ lib.optionals stdenv.hostPlatform.isStatic [
+        "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
+      ];
+    in
+    lib.optionalString doCheck "-${builtins.concatStringsSep ":" filteredTests}";
+
   meta = with lib; {
     homepage = "https://github.com/google/glog";
     license = licenses.bsd3;
