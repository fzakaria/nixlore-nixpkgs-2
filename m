From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2: 0.17.0 -> 0.19.1
Date: Sun, 24 Sep 2023 12:09:36 +0000
Message-ID: <257081.patch.235ab465f53e@nixpkgs.nixlore.dev>
In-Reply-To: <257081@nixpkgs.nixlore.dev>
References: <257081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257081/commits/235ab465f53e00bee480da11e523a8b18f2331ba
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ngtcp2/default.nix | 34 +++++++------------
 1 file changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
index 9bfd3324242a..7079dfaa99f7 100644
--- a/pkgs/development/libraries/ngtcp2/default.nix
+++ b/pkgs/development/libraries/ngtcp2/default.nix
@@ -1,41 +1,31 @@
-{ lib, stdenv, fetchFromGitHub
+{ lib
+, stdenv
+, fetchFromGitHub
 , cmake
-, cunit, ncurses
-, libev, nghttp3, quictls
-, withJemalloc ? false, jemalloc
+, cunit
+, ncurses
+, quictls
+, withJemalloc ? false
+, jemalloc
 , curlHTTP3
 }:
 
 stdenv.mkDerivation rec {
   pname = "ngtcp2";
-  version = "0.17.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "ngtcp2";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-vY3RooC8ttezru6vAqbG1MU5uZhD8fLnlEYVYS3pFRk=";
+    hash = "sha256-agiQRy/e5VS+ANxajXYi5huRjQQ2M8eddH/AzmwnHdQ=";
   };
 
-  outputs = [ "out" "dev" "doc" ];
-
   nativeBuildInputs = [ cmake ];
-  nativeCheckInputs = [ cunit ncurses ];
-  buildInputs = [ libev nghttp3 quictls ] ++ lib.optional withJemalloc jemalloc;
-
-  cmakeFlags = [
-    "-DENABLE_STATIC_LIB=OFF"
-  ];
-
-  preConfigure = ''
-    # https://github.com/ngtcp2/ngtcp2/issues/858
-    # Fix ngtcp2_crypto_openssl remnants.
-    substituteInPlace crypto/includes/CMakeLists.txt \
-      --replace 'ngtcp2/ngtcp2_crypto_openssl.h' 'ngtcp2/ngtcp2_crypto_quictls.h'
-  '';
+  buildInputs = [ quictls ] ++ lib.optional withJemalloc jemalloc;
 
   doCheck = true;
-  enableParallelBuilding = true;
+  nativeCheckInputs = [ cunit ncurses ];
 
   passthru.tests = {
     inherit curlHTTP3;
