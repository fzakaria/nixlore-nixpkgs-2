From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.types: init packageByOutPath
Date: Thu, 14 Sep 2023 10:01:39 +0000
Message-ID: <255086.patch.ac776d6adc8f@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086/commits/ac776d6adc8f050db83b1637196bde6729807d71
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index cea63c598321..c16650efe1f2 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -502,6 +502,15 @@ rec {
           else res;
     };
 
+    packageByOutPath =
+      package // {
+        merge = loc: defs:
+          let res = mergeEqualOption loc defs;
+          in if builtins.isPath res || (builtins.isString res && ! builtins.hasContext res)
+            then toDerivation res
+            else res;
+      };
+
     shellPackage = package // {
       check = x: isDerivation x && hasAttr "shellPath" x;
     };
