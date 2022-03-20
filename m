From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot_pigeonhole: Add/build with managesieve support
Date: Sun, 20 Mar 2022 10:50:37 +0000
Message-ID: <164957.patch.7978412de0d3@nixpkgs.nixlore.dev>
In-Reply-To: <164957@nixpkgs.nixlore.dev>
References: <164957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164957/commits/7978412de0d356dc28bbf611bd4cf5d9d5235dfc
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows using 'protocols = sieve' in the dovecot configuration.
Managesieve allows managing sieve scripts stored on the server over the
network.
---
 pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
index 3f1f2d270a36..154d7d4d8424 100644
--- a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, dovecot, openssl }:
+{ lib, stdenv, fetchurl, dovecot, openssl, withManagesieve ? true }:
 let
   dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
 in stdenv.mkDerivation rec {
@@ -25,7 +25,7 @@ in stdenv.mkDerivation rec {
     "--with-dovecot=${dovecot}/lib/dovecot"
     "--without-dovecot-install-dirs"
     "--with-moduledir=$(out)/lib/dovecot"
-  ];
+  ] ++ lib.optional withManagesieve "--with-managesieve";
 
   enableParallelBuilding = true;
 
