From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdns-recursor: add nixos test to passthru.tests
Date: Mon, 12 Oct 2020 14:51:41 +0000
Message-ID: <100337.patch.75dd806963c0@nixpkgs.nixlore.dev>
In-Reply-To: <100337@nixpkgs.nixlore.dev>
References: <100337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100337/commits/75dd806963c03c3a6bdf8e2aae23791bc8a7d405
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
