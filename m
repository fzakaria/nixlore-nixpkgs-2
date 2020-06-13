From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: install static libraries to dev
Date: Sat, 13 Jun 2020 03:50:14 +0000
Message-ID: <90218.patch.9d1db4bf7df6@nixpkgs.nixlore.dev>
In-Reply-To: <90218@nixpkgs.nixlore.dev>
References: <90218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90218/commits/9d1db4bf7df68262b344a31e285789e33427c0b8
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Achieved by patching cmake "install()" directive to ensure that
$dev/lib/cmake is generated with correct paths.

If we don't want to build static libraries we should be setting
ZSTD_BUILD_STATIC to OFF instead.

Fixes: 7f76daac ('zstd: get rid of static libs if enableShared')
---
 pkgs/tools/compression/zstd/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index f919fb92ed1d..a12bd7c3b8c3 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -28,6 +28,12 @@ stdenv.mkDerivation rec {
     # work fine, and I'm not sure how to write the condition.
     ++ stdenv.lib.optional stdenv.hostPlatform.isWindows ./mcfgthreads-no-pthread.patch;
 
+  postPatch = ''
+    substituteInPlace build/cmake/lib/CMakeLists.txt \
+      --replace 'ARCHIVE DESTINATION "''${CMAKE_INSTALL_LIBDIR}"' \
+                "ARCHIVE DESTINATION \"''${!outputDev}/lib\""
+  '';
+
   cmakeFlags = [
     "-DZSTD_BUILD_SHARED:BOOL=${if enableShared then "ON" else "OFF"}"
     # They require STATIC for bin/zstd and tests.
@@ -56,8 +62,6 @@ stdenv.mkDerivation rec {
     substituteInPlace ../programs/zstdless \
       --replace "zstdcat" "$bin/bin/zstdcat"
   '';
-  # Don't duplicate the library code in runtime closures.
-  postInstall = stdenv.lib.optionalString enableShared ''rm "$out"/lib/libzstd.a'';
 
   outputs = [ "bin" "dev" "man" "out" ];
 
