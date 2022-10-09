From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libxcrypt: add passthru tests
Date: Sun, 09 Oct 2022 19:31:33 +0000
Message-ID: <195271.patch.9c6406d20fcc@nixpkgs.nixlore.dev>
In-Reply-To: <195271@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271/commits/9c6406d20fcc8c7b9545653fcabab510b65af63b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shadow test uses a password that is hashed with libxcrypt and the
login test uses the passwd command.
---
 pkgs/development/libraries/libxcrypt/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 44b906f0d2f6..d5025bc38543 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, perl }:
+{ lib, stdenv, fetchurl, perl, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "libxcrypt";
@@ -30,6 +30,10 @@ stdenv.mkDerivation rec {
 
   doCheck = !stdenv.hostPlatform.isMusl;
 
+  passthru.tests = {
+    inherit (nixosTests) login shadow;
+  };
+
   meta = with lib; {
     description = "Extended crypt library for descrypt, md5crypt, bcrypt, and others";
     homepage = "https://github.com/besser82/libxcrypt/";
