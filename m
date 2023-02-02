From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbitcoin: minor cleanup
Date: Thu, 02 Feb 2023 16:28:12 +0000
Message-ID: <214213.patch.abf3c26016d6@nixpkgs.nixlore.dev>
In-Reply-To: <214213@nixpkgs.nixlore.dev>
References: <214213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214213/commits/abf3c26016d654a6aa24cd61c1fb5ba89bc97ed1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/libbitcoin/libbitcoin.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/libbitcoin/libbitcoin.nix b/pkgs/tools/misc/libbitcoin/libbitcoin.nix
index 88f9a81561b7..347d6eae7ce4 100644
--- a/pkgs/tools/misc/libbitcoin/libbitcoin.nix
+++ b/pkgs/tools/misc/libbitcoin/libbitcoin.nix
@@ -1,13 +1,10 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook
 , boost, secp256k1 }:
 
-let
+stdenv.mkDerivation rec {
   pname = "libbitcoin";
   version = "3.6.0";
 
-in stdenv.mkDerivation {
-  name = "${pname}-${version}";
-
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
@@ -34,7 +31,6 @@ in stdenv.mkDerivation {
     homepage = "https://libbitcoin.info/";
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ ];
-
     # AGPL with a lesser clause
     license = licenses.agpl3;
   };
