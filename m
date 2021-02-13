From: "idontgetoutmuch" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/science/math/R/default.nix
Date: Sat, 13 Feb 2021 13:00:50 +0000
Message-ID: <113002.patch.706505a35480@nixpkgs.nixlore.dev>
In-Reply-To: <113002@nixpkgs.nixlore.dev>
References: <113002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113002/commits/706505a35480985f852a9cd2826201c268e35707
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zseri <zseri.devel@ytrizja.de>
---
 pkgs/applications/science/math/R/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 7fece3745734..59a5d2450e61 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     ./fix-failing-test.patch
   ];
 
-  prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
+  prePatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace configure --replace "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib"
     substituteInPlace configure --replace "-install_name libRlapack.dylib" "-install_name $out/lib/R/lib/libRlapack.dylib"
     substituteInPlace configure --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
