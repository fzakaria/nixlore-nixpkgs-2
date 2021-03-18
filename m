From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] haxePackages.polymod: init at unstable-2021-04-06
Date: Thu, 18 Mar 2021 23:45:01 +0000
Message-ID: <116800.patch.57a60368ffd4@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/57a60368ffd4f616b7a269d8df79c1770dc5802e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index d1081e8e86e6..0999c083ae77 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -188,5 +188,20 @@ let
       };
     };
 
+    polymod = buildHaxeLib {
+      libname = "polymod";
+      version = "unstable-2021-04-06";
+      src = fetchFromGitHub {
+        owner = "larsiusprime";
+        repo = "polymod";
+        rev = "bb5f0a120419ac3a7132d96aff1e6f7a36b97d67";
+        sha256 = "1afrajf4mcw0kqz64gsa8h71r54c4i6hhb2pn6kw6z4rg3ilixlf";
+      };
+      meta = with lib; {
+        license = licenses.mit;
+        description = "Atomic modding framework for Haxe games/apps";
+      };
+    };
+
   };
 in self
