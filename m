From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] net-snmp: remove autoreconfHook
Date: Tue, 05 Sep 2023 17:18:23 +0000
Message-ID: <253475.patch.667c0f50159a@nixpkgs.nixlore.dev>
In-Reply-To: <253475@nixpkgs.nixlore.dev>
References: <253475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253475/commits/667c0f50159a9c8bb173c40a2b05b20e80084000
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually we can use the configure scripts included in the release tarball. This
was added in 552143224a8c0475b116d185a3b67d4cf5e0dfcd almost 10 years ago to
fix the build, but is no longer necessary.
---
 pkgs/servers/monitoring/net-snmp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/net-snmp/default.nix b/pkgs/servers/monitoring/net-snmp/default.nix
index 2a49eda4530f8..b7d59e0079278 100644
--- a/pkgs/servers/monitoring/net-snmp/default.nix
+++ b/pkgs/servers/monitoring/net-snmp/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook, removeReferencesTo
+{ lib, stdenv, fetchurl, fetchpatch, removeReferencesTo
 , file, openssl, perl, perlPackages, nettools
 , withPerlTools ? false }: let
 
@@ -44,7 +44,7 @@ in stdenv.mkDerivation rec {
     substituteInPlace testing/fulltests/support/simple_TESTCONF.sh --replace "/bin/netstat" "${nettools}/bin/netstat"
   '';
 
-  nativeBuildInputs = [ autoreconfHook nettools removeReferencesTo file ];
+  nativeBuildInputs = [ nettools removeReferencesTo file ];
   buildInputs = [ openssl ]
     ++ lib.optional withPerlTools perlWithPkgs;
 
