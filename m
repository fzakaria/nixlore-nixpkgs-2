From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] arrow-cpp: use lib.optionalString when check doInstallCheck
Date: Thu, 04 Nov 2021 12:48:51 +0000
Message-ID: <144609.patch.485a4da75715@nixpkgs.nixlore.dev>
In-Reply-To: <144609@nixpkgs.nixlore.dev>
References: <144609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144609/commits/485a4da757158cfe45cd24e25479bf419f1ae27e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrow-cpp/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index e511b2d05049..5160856d29b9 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -156,12 +156,9 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional (!stdenv.isx86_64) "-DARROW_USE_SIMD=OFF";
 
   doInstallCheck = true;
-  ARROW_TEST_DATA =
-    if doInstallCheck then "${arrow-testing}/data" else null;
-  PARQUET_TEST_DATA =
-    if doInstallCheck then "${parquet-testing}/data" else null;
+  ARROW_TEST_DATA = lib.optionalString doInstallCheck "${arrow-testing}/data";
+  PARQUET_TEST_DATA = lib.optionalString doInstallCheck "${parquet-testing}/data";
   GTEST_FILTER =
-    if doInstallCheck then
       let
         # Upstream Issue: https://issues.apache.org/jira/browse/ARROW-11398
         filteredTests = lib.optionals stdenv.hostPlatform.isAarch64 [
@@ -170,7 +167,7 @@ stdenv.mkDerivation rec {
           "TestCompareKernel.PrimitiveRandomTests"
         ];
       in
-      "-${builtins.concatStringsSep ":" filteredTests}" else null;
+      lib.optionalString doInstallCheck "-${builtins.concatStringsSep ":" filteredTests}";
   installCheckInputs = [ perl which ];
   installCheckPhase =
     let
