From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pdns-recursor: add nixos test to passthru.tests
Date: Tue, 13 Oct 2020 13:50:45 +0000
Message-ID: <100416.patch.c01475888702@nixpkgs.nixlore.dev>
In-Reply-To: <100416@nixpkgs.nixlore.dev>
References: <100416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100416/commits/c0147588870288487c76feca26b59a6e301b936a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75dd806963c03c3a6bdf8e2aae23791bc8a7d405)
---
 pkgs/servers/dns/pdns-recursor/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
index 7d54f44d53c9..56a2a29c1cd4 100644
--- a/pkgs/servers/dns/pdns-recursor/default.nix
+++ b/pkgs/servers/dns/pdns-recursor/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, boost
+{ stdenv, fetchurl, pkgconfig, boost, nixosTests
 , openssl, systemd, lua, luajit, protobuf
 , enableProtoBuf ? false
 }:
@@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests = {
+    nixos = nixosTests.pdns-recursor;
+  };
+
   meta = {
     description = "A recursive DNS server";
     homepage = "https://www.powerdns.com/";
