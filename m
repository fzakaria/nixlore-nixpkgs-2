From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coturn: add test for static-auth-secret-file
Date: Sat, 03 Jul 2021 01:59:02 +0000
Message-ID: <129059.patch.5df1e9d93d98@nixpkgs.nixlore.dev>
In-Reply-To: <129059@nixpkgs.nixlore.dev>
References: <129059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129059/commits/5df1e9d93d98500129b5d0179721e7b6ba787707
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds passthru.tests.coturn = nixosTests.coturn;
---
 pkgs/servers/coturn/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/coturn/default.nix b/pkgs/servers/coturn/default.nix
index 73b1ba01844a..d076f763bf96 100644
--- a/pkgs/servers/coturn/default.nix
+++ b/pkgs/servers/coturn/default.nix
@@ -8,6 +8,7 @@
 , libprom
 , libpromhttp
 , libmicrohttpd
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +35,8 @@ stdenv.mkDerivation rec {
     ./pure-configure.patch
   ];
 
+  passthru.tests.coturn = nixosTests.coturn;
+
   meta = with lib; {
     homepage = "https://coturn.net/";
     license = with licenses; [ bsd3 ];
