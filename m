From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnatspec: fix build on darwin
Date: Sat, 28 May 2022 13:30:14 +0000
Message-ID: <175127.patch.8e113240bbf7@nixpkgs.nixlore.dev>
In-Reply-To: <175127@nixpkgs.nixlore.dev>
References: <175127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175127/commits/8e113240bbf7e5b630cde79b0fe27f8ed97131e7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken in 3c12e95ad18367c92865bd13aef68c402fa76036 when parentheses
were removed, changing the semantics.

add libiconv universally to avoid such mixups.
---
 pkgs/development/libraries/libnatspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libnatspec/default.nix b/pkgs/development/libraries/libnatspec/default.nix
index 996a8d32c62f..dd68411c2ae8 100644
--- a/pkgs/development/libraries/libnatspec/default.nix
+++ b/pkgs/development/libraries/libnatspec/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ popt ];
 
+  propagatedBuildInputs = [ libiconv ];
+
   meta = with lib; {
     broken = stdenv.isDarwin;
     homepage = "http://natspec.sourceforge.net/";
@@ -20,6 +22,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     license = licenses.lgpl21;
   };
-} // lib.optionalAttrs (!stdenv.isLinux) {
-  propagatedBuildInputs = [ libiconv ];
 }
