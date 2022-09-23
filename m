From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ngtcp2-gnutls: add passthru.tests
Date: Fri, 23 Sep 2022 12:21:55 +0000
Message-ID: <192607.patch.a791d4059cd4@nixpkgs.nixlore.dev>
In-Reply-To: <192607@nixpkgs.nixlore.dev>
References: <192607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192607/commits/a791d4059cd428134c3859f6825c1781bbb85182
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ngtcp2/gnutls.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ngtcp2/gnutls.nix b/pkgs/development/libraries/ngtcp2/gnutls.nix
index b8b0e03308ae..ed0e3c9dfa12 100644
--- a/pkgs/development/libraries/ngtcp2/gnutls.nix
+++ b/pkgs/development/libraries/ngtcp2/gnutls.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub
 , autoreconfHook, pkg-config
 , gnutls
-, cunit, ncurses
+, cunit, ncurses, knot-dns
 }:
 
 stdenv.mkDerivation rec {
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
   checkInputs = [ cunit ]
     ++ lib.optional stdenv.isDarwin ncurses;
 
+  passthru.tests = knot-dns.passthru.tests; # the only consumer so far
+
   meta = with lib; {
     homepage = "https://github.com/ngtcp2/ngtcp2";
     description = "an effort to implement RFC9000 QUIC protocol.";
