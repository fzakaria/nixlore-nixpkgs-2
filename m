From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] powerdns: add nixos test to passthru.tests
Date: Thu, 08 Oct 2020 23:57:32 +0000
Message-ID: <100061.patch.6019fb179b53@nixpkgs.nixlore.dev>
In-Reply-To: <100061@nixpkgs.nixlore.dev>
References: <100061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100061/commits/6019fb179b53c2ac0e7e88e1cf4b78d53c42326f
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/powerdns/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/dns/powerdns/default.nix b/pkgs/servers/dns/powerdns/default.nix
index 197b3095ab01..cacd5b7c54fe 100644
--- a/pkgs/servers/dns/powerdns/default.nix
+++ b/pkgs/servers/dns/powerdns/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig
+{ stdenv, fetchurl, pkgconfig, nixosTests
 , boost, libyamlcpp, libsodium, sqlite, protobuf, openssl, systemd
 , mysql57, postgresql, lua, openldap, geoip, curl, opendbx, unixODBC
 }:
@@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   doCheck = true;
 
+  passthru.tests = {
+    nixos = nixosTests.powerdns;
+  };
+
   meta = with stdenv.lib; {
     description = "Authoritative DNS server";
     homepage = "https://www.powerdns.com";
