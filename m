From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/78] gnutls: patch CVE-2023-0361
Date: Wed, 22 Feb 2023 21:38:08 +0000
Message-ID: <217748.patch.a5fe664c226a@nixpkgs.nixlore.dev>
In-Reply-To: <217748@nixpkgs.nixlore.dev>
References: <217748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217748/commits/a5fe664c226a2e2b071aba4edcfb564a86884518
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gnutls/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 4ab7360f1f07..390df72cefac 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -1,4 +1,5 @@
 { config, lib, stdenv, fetchurl, zlib, lzo, libtasn1, nettle, pkg-config, lzip
+, fetchpatch
 , perl, gmp, autoconf, automake, libidn2, libiconv
 , unbound, dns-root-data, gettext, util-linux
 , cxxBindings ? !stdenv.hostPlatform.isStatic # tries to link libstdc++.so
@@ -48,6 +49,13 @@ stdenv.mkDerivation rec {
   outputDoc  = "devdoc";
 
   patches = [ ./nix-ssl-cert-file.patch ]
+    ++ [(fetchpatch {
+      # http://www.gnutls.org/security-new.html#GNUTLS-SA-2020-07-14
+      # https://gitlab.com/gnutls/gnutls/-/merge_requests/1698
+      name = "cve-2023-0361.patch";
+      url = "https://gitlab.com/gnutls/gnutls/-/commit/80a6ce8ddb02477cd724cd5b2944791aaddb702a.diff";
+      sha256 = "sha256-vHpP3EPwOsFuiOmL4yGjhA/x3ytKzZniRdUFENsoM3E=";
+    })]
     # Disable native add_system_trust.
     # FIXME: apparently it's not enough to drop the framework anymore; maybe related to
     # https://gitlab.com/gnutls/gnutls/-/commit/c19cb93d492e45141bfef9b926dfeba36003261c
