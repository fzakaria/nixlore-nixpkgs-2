From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] crc32c: move cmakeFlags up
Date: Sat, 30 Oct 2021 12:12:57 +0000
Message-ID: <143839.patch.56957e075b8b@nixpkgs.nixlore.dev>
In-Reply-To: <143839@nixpkgs.nixlore.dev>
References: <143839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143839/commits/56957e075b8ba894d1b6a20887c321aa3b9c9a93
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/crc32c/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/crc32c/default.nix b/pkgs/development/libraries/crc32c/default.nix
index b7dce258005b..609fa5a5c15a 100644
--- a/pkgs/development/libraries/crc32c/default.nix
+++ b/pkgs/development/libraries/crc32c/default.nix
@@ -23,6 +23,13 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isAarch64 "-march=armv8-a+crc";
 
+  cmakeFlags = [
+    "-DCRC32C_INSTALL=1"
+    "-DCRC32C_BUILD_TESTS=1"
+    "-DCRC32C_BUILD_BENCHMARKS=0"
+    "-DCRC32C_USE_GLOG=0"
+  ] ++ lib.optionals (!staticOnly) [ "-DBUILD_SHARED_LIBS=1" ];
+
   doCheck = false;
   doInstallCheck = true;
 
@@ -34,12 +41,6 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
-  cmakeFlags = [
-    "-DCRC32C_INSTALL=1"
-    "-DCRC32C_BUILD_TESTS=1"
-    "-DCRC32C_BUILD_BENCHMARKS=0"
-    "-DCRC32C_USE_GLOG=0"
-  ] ++ lib.optionals (!staticOnly) [ "-DBUILD_SHARED_LIBS=1" ];
 
   meta = with lib; {
     homepage = "https://github.com/google/crc32c";
