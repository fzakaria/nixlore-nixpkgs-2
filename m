From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] isl: pname/version -> name
Date: Fri, 19 Nov 2021 22:47:30 +0000
Message-ID: <146693.patch.12e8e9354fd9@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693/commits/12e8e9354fd991a37ec66baa3854cde21229ebbf
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pname/version is preferred, but causes rebuilds here.
let's do the cleanup separately from the mass rebuild,
to use the 0-rebuild-count as a 'nothing up my sleeve' gesture
---
 pkgs/development/libraries/isl/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index b5240822d6fc..2b61c3ab2008 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -7,9 +7,8 @@
 { lib, stdenv, fetchurl, gmp
 }:
 
-stdenv.mkDerivation rec {
-  pname = "isl";
-  inherit version;
+stdenv.mkDerivation {
+  name = "isl-${version}";
 
   src = fetchurl {
     inherit urls sha256;
