From: "Zhenya Vinogradov" <zhenyavinogradov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: fix icon location in the kernel definition
Date: Thu, 19 Aug 2021 09:33:54 +0000
Message-ID: <134779.patch.6714723bfaba@nixpkgs.nixlore.dev>
In-Reply-To: <134779@nixpkgs.nixlore.dev>
References: <134779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134779/commits/6714723bfaba81b96543818f248b4c07d11cb2d9
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icon location is incorrect, `doc` directory exists inside `src`
directory, but not on the top level.
---
 pkgs/applications/science/math/sage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
index e39db4b1ac2d..b7821db1f9a7 100644
--- a/pkgs/applications/science/math/sage/default.nix
+++ b/pkgs/applications/science/math/sage/default.nix
@@ -38,8 +38,8 @@ let
     ];
     language = "sagemath";
     # just one 16x16 logo is available
-    logo32 = "${sage-src}/doc/common/themes/sage/static/sageicon.png";
-    logo64 = "${sage-src}/doc/common/themes/sage/static/sageicon.png";
+    logo32 = "${sage-src}/src/doc/common/themes/sage/static/sageicon.png";
+    logo64 = "${sage-src}/src/doc/common/themes/sage/static/sageicon.png";
   };
 
   three = callPackage ./threejs-sage.nix { };
