From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] hivex: strictDeps
Date: Thu, 12 Jan 2023 12:31:06 +0000
Message-ID: <210346.patch.22f9452996b3@nixpkgs.nixlore.dev>
In-Reply-To: <210346@nixpkgs.nixlore.dev>
References: <210346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210346/commits/22f9452996b372325c51b45dbd75cf1ec499d75d
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually getting this to cross-compile will take a bunch more effort,
but this is a start.
---
 pkgs/development/libraries/hivex/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/hivex/default.nix b/pkgs/development/libraries/hivex/default.nix
index c0bc0e3faa63..ec94e53afa2c 100644
--- a/pkgs/development/libraries/hivex/default.nix
+++ b/pkgs/development/libraries/hivex/default.nix
@@ -1,5 +1,6 @@
-{ lib, stdenv, fetchurl, pkg-config, autoreconfHook, makeWrapper
-, perlPackages, libxml2, libintl }:
+{ lib, stdenv, fetchurl, pkg-config, autoreconfHook, makeWrapper, perlPackages
+, libxml2, libintl
+}:
 
 stdenv.mkDerivation rec {
   pname = "hivex";
@@ -12,7 +13,8 @@ stdenv.mkDerivation rec {
 
   patches = [ ./hivex-syms.patch ];
 
-  nativeBuildInputs = [ autoreconfHook makeWrapper pkg-config ];
+  strictDeps = true;
+  nativeBuildInputs = [ autoreconfHook makeWrapper perlPackages.perl pkg-config ];
   buildInputs = [
     libxml2
   ]
