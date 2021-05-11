From: "Bruce Toll" <4109762+tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: remove unnecessary python dependency
Date: Tue, 11 May 2021 19:16:55 +0000
Message-ID: <122623.patch.9c85535bc7d5@nixpkgs.nixlore.dev>
In-Reply-To: <122623@nixpkgs.nixlore.dev>
References: <122623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122623/commits/9c85535bc7d560d9180bebb33e6474d5ddb90953
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python bindings were removed in versions starting with 3.9.0.

See: https://git.osgeo.org/gitea/geos/geos/pulls/111
---
 pkgs/development/libraries/geos/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
index 19b03eb620ce..355e9e5f07ff 100644
--- a/pkgs/development/libraries/geos/default.nix
+++ b/pkgs/development/libraries/geos/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, python }:
+{ lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   pname = "geos";
@@ -11,8 +11,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  buildInputs = [ python ];
-
   # https://trac.osgeo.org/geos/ticket/993
   configureFlags = lib.optional stdenv.isAarch32 "--disable-inline";
 
