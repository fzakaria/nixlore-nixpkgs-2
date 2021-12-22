From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] knot-dns: add knot-resolver build into passthru.tests
Date: Wed, 22 Dec 2021 13:20:49 +0000
Message-ID: <151756.patch.fdca9124da65@nixpkgs.nixlore.dev>
In-Reply-To: <151756@nixpkgs.nixlore.dev>
References: <151756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151756/commits/fdca9124da65aa46eea30a5a7c6cc7b191aab95d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c83103e77ce9ccb54246a5830c63e0d7d922907d)
---
 pkgs/servers/dns/knot-dns/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/knot-dns/default.nix b/pkgs/servers/dns/knot-dns/default.nix
index 76ac1057a83b..ab7a152a81c0 100644
--- a/pkgs/servers/dns/knot-dns/default.nix
+++ b/pkgs/servers/dns/knot-dns/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, pkg-config, gnutls, liburcu, lmdb, libcap_ng, libidn2, libunistring
 , systemd, nettle, libedit, zlib, libiconv, libintl, libmaxminddb, libbpf, nghttp2, libmnl
-, autoreconfHook, nixosTests
+, autoreconfHook, nixosTests, knot-resolver
 }:
 
 stdenv.mkDerivation rec {
@@ -53,7 +53,10 @@ stdenv.mkDerivation rec {
     rm -r "$out"/lib/*.la
   '';
 
-  passthru.tests = { inherit (nixosTests) knot; };
+  passthru.tests = {
+    inherit (nixosTests) knot;
+    inherit knot-resolver;
+  };
 
   meta = with lib; {
     description = "Authoritative-only DNS server from .cz domain registry";
