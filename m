From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libidn: re-enable tests
Date: Mon, 17 May 2021 08:12:39 +0000
Message-ID: <123330.patch.208b61fe8bbb@nixpkgs.nixlore.dev>
In-Reply-To: <123330@nixpkgs.nixlore.dev>
References: <123330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123330/commits/208b61fe8bbbfe5e10aad8c68b1cdd44fb24bd4f
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests where disabled for a long time, but they seem to pass now.

Succesfully built libidn and pkgsMusl.libidn on linux-x86_64.
---
 pkgs/development/libraries/libidn/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/libidn/default.nix b/pkgs/development/libraries/libidn/default.nix
index d35cf5d92a5f..17d03314fef2 100644
--- a/pkgs/development/libraries/libidn/default.nix
+++ b/pkgs/development/libraries/libidn/default.nix
@@ -11,15 +11,10 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "dev" "out" "info" "devdoc" ];
 
-  # broken with gcc-7
-  #doCheck = !stdenv.isDarwin && !stdenv.hostPlatform.isMusl;
-
   hardeningDisable = [ "format" ];
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 
-  doCheck = false; # fails
-
   meta = {
     homepage = "https://www.gnu.org/software/libidn/";
     description = "Library for internationalized domain names";
