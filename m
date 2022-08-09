From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] gnutls: patch CVE-2022-2509
Date: Tue, 09 Aug 2022 08:04:13 +0000
Message-ID: <185759.patch.80ed09fe79cc@nixpkgs.nixlore.dev>
In-Reply-To: <185759@nixpkgs.nixlore.dev>
References: <185759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185759/commits/80ed09fe79ccb8753fc6e7c55e6f5c7614ee8146
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gnutls/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 627e5f46f728..ce4016dded1a 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -1,4 +1,5 @@
 { config, lib, stdenv, fetchurl, zlib, lzo, libtasn1, nettle, pkg-config, lzip
+, fetchpatch
 , perl, gmp, autoconf, automake, libidn2, libiconv
 , unbound, dns-root-data, gettext, util-linux
 , cxxBindings ? !stdenv.hostPlatform.isStatic # tries to link libstdc++.so
@@ -33,7 +34,15 @@ stdenv.mkDerivation rec {
   outputInfo = "devdoc";
   outputDoc  = "devdoc";
 
-  patches = [ ./nix-ssl-cert-file.patch ]
+  patches = [
+      ./nix-ssl-cert-file.patch
+      (fetchpatch {
+        name = "CVE-2022-2509.patch";
+        url = "https://gitlab.com/gnutls/gnutls/-/commit/ce37f9eb265dbe9b6d597f5767449e8ee95848e2.diff";
+        includes = [ "lib/x509/pkcs7.c" ]; # avoid conflicts in NEWS and tests/Makefile.am
+        sha256 = "sha256-4OKZMPwkANeOwVQewTwB6uRPPM28skcVYaqdppFiPKo=";
+      })
+    ]
     # Disable native add_system_trust.
     ++ lib.optional (isDarwin && !withSecurity) ./no-security-framework.patch;
 
