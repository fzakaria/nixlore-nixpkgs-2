From: "idontgetoutmuch" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/science/math/R/default.nix
Date: Sat, 13 Feb 2021 13:00:51 +0000
Message-ID: <113002.patch.52ddcfd5f603@nixpkgs.nixlore.dev>
In-Reply-To: <113002@nixpkgs.nixlore.dev>
References: <113002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113002/commits/52ddcfd5f6031bdb3e0bd01b3f226ca5a67b38a1
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/math/R/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 59a5d2450e61..e41dbb546ea4 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -33,9 +33,10 @@ stdenv.mkDerivation rec {
   ];
 
   prePatch = lib.optionalString stdenv.isDarwin ''
-    substituteInPlace configure --replace "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib"
-    substituteInPlace configure --replace "-install_name libRlapack.dylib" "-install_name $out/lib/R/lib/libRlapack.dylib"
-    substituteInPlace configure --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
+    substituteInPlace configure \
+      --replace "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib" \
+      --replace "-install_name libRlapack.dylib" "-install_name $out/lib/R/lib/libRlapack.dylib" \
+      --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
   '';
 
   dontDisableStatic = static;
