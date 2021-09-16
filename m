From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: fix gcc-11 build by disabling warnings
Date: Thu, 16 Sep 2021 23:13:08 +0000
Message-ID: <138202.patch.dbc2757d4539@nixpkgs.nixlore.dev>
In-Reply-To: <138202@nixpkgs.nixlore.dev>
References: <138202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138202/commits/dbc2757d4539852cd3f34ae21befa7112485b5c7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on gcc-11. Example reproducer:

    $ nix-build -E 'with import ./. {}; mbedtls.override { stdenv = gcc11Stdenv; }'
    ...
    /build/source/library/ssl_tls.c:3334:5: error:
      'mbedtls_sha512_finish_ret' accessing 64 bytes in a region
        of size 48 [-Werror=stringop-overflow=]
     3334 |     finish( &sha512, padbuf );
          |     ^~~~~~~~~~~~~~~~~~~~~~~~~

Instead of backporting an API change let's disable warnings.
---
 pkgs/development/libraries/mbedtls/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
index 9210f18ed962..c074aa2efbe1 100644
--- a/pkgs/development/libraries/mbedtls/default.nix
+++ b/pkgs/development/libraries/mbedtls/default.nix
@@ -33,10 +33,12 @@ stdenv.mkDerivation rec {
     perl scripts/config.pl set MBEDTLS_THREADING_PTHREAD    # POSIX thread wrapper layer for the threading layer.
   '';
 
-  cmakeFlags = [ "-DUSE_SHARED_MBEDTLS_LIBRARY=on" ];
-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
-    "-Wno-error=format"
-    "-Wno-error=format-truncation"
+  cmakeFlags = [
+    "-DUSE_SHARED_MBEDTLS_LIBRARY=on"
+
+    # Blanket -Werror produces false positives on fresh
+    # toolchains and on non-default CFLAGS (like -Wformat).
+    "-DMBEDTLS_FATAL_WARNINGS=off"
   ];
 
   meta = with lib; {
