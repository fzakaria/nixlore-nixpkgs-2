From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added options for building with tls and mbedtls
Date: Sun, 28 Aug 2022 17:43:51 +0000
Message-ID: <188668.patch.b2c1777ab9bd@nixpkgs.nixlore.dev>
In-Reply-To: <188668@nixpkgs.nixlore.dev>
References: <188668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188668/commits/b2c1777ab9bd8109bbc6407f423d281c2a8368da
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added self as maintainer
---
 pkgs/development/libraries/nng/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nng/default.nix b/pkgs/development/libraries/nng/default.nix
index 69fde25bb5c9..f7816b17ac7f 100644
--- a/pkgs/development/libraries/nng/default.nix
+++ b/pkgs/development/libraries/nng/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, ninja }:
+{ lib, stdenv, fetchFromGitHub, cmake, ninja, mbedtlsSupport ? true, tlsSupport ? true, mbedtls }:
 
 stdenv.mkDerivation rec {
   pname = "nng";
@@ -11,9 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-qbjMLpPk5FxH710Mf8AIraY0mERbaxVVhTT94W0EV+k=";
   };
 
-  nativeBuildInputs = [ cmake ninja ];
+  nativeBuildInputs = [ cmake ninja ]
+    ++ lib.optionals mbedtlsSupport [ mbedtls ];
 
-  cmakeFlags = [ "-G Ninja" ];
+  buildInputs = lib.optional mbedtlsSupport [ mbedtls ];
+
+  cmakeFlags = [ "-G Ninja" ]
+    ++ lib.optionals mbedtlsSupport [ "-DMBEDTLS_ROOT_DIR=${mbedtls}" ]
+    ++ lib.optionals (tlsSupport || mbedtlsSupport) [ "-DNNG_ENABLE_TLS=ON" ];
 
   meta = with lib; {
     homepage = "https://nng.nanomsg.org/";
@@ -21,5 +26,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     mainProgram = "nngcat";
     platforms = platforms.unix;
+    maintainers = with maintainers; [ nviets ];
   };
 }
