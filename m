From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepalived: fixes CVE-2021-44225
Date: Thu, 27 Jan 2022 20:05:47 +0000
Message-ID: <157042.patch.74bd6dd67ce9@nixpkgs.nixlore.dev>
In-Reply-To: <157042@nixpkgs.nixlore.dev>
References: <157042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157042/commits/74bd6dd67ce902928d467e586850ee85232415be
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-jpw2-cwxg-4qv8
---
 pkgs/tools/networking/keepalived/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/keepalived/default.nix b/pkgs/tools/networking/keepalived/default.nix
index 22606ec78b69..fcb156679b60 100644
--- a/pkgs/tools/networking/keepalived/default.nix
+++ b/pkgs/tools/networking/keepalived/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, nixosTests
 , file, libmnl, libnftnl, libnl
-, net-snmp, openssl, pkg-config
+, net-snmp, openssl, fetchpatch, pkg-config
 , autoreconfHook }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +23,14 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/acassen/keepalived/commit/7977fec0be89ae6fe87405b3f8da2f0b5e415e3d.patch";
+      sha256 = "sha256-9TVFkgjACxln417txdVS2pCYJt5XxXWoW/afWCtKLHk=";
+      name = "CVE-2021-44225.patch";
+    })
+  ];
+
   enableParallelBuilding = true;
 
   passthru.tests.keepalived = nixosTests.keepalived;
