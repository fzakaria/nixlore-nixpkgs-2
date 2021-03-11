From: "Andrei Pampu" <pampu.s.andrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sonarr: add test passthru
Date: Thu, 11 Mar 2021 15:07:07 +0000
Message-ID: <115944.patch.9c6e61ab4eae@nixpkgs.nixlore.dev>
In-Reply-To: <115944@nixpkgs.nixlore.dev>
References: <115944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115944/commits/9c6e61ab4eae2e4fabd7b357bf47e53860bc6ff0
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sonarr/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
index 2a7c6feb5c36..e695962a987c 100644
--- a/pkgs/servers/sonarr/default.nix
+++ b/pkgs/servers/sonarr/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, ... }:
+{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, nixosTests, ... }:
 
 stdenv.mkDerivation rec {
   pname = "sonarr";
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
           curl sqlite libmediainfo ]}
   '';
 
+  passthru.tests = {
+    smoke-test = nixosTests.sonarr;
+  };
+
   meta = {
     description = "Smart PVR for newsgroup and bittorrent users";
     homepage = "https://sonarr.tv/";
