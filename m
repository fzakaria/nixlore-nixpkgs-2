From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] lib/attrsets.nix: add unionOfDisjoint
Date: Sat, 01 Oct 2022 14:50:50 +0000
Message-ID: <193918.patch.47de66b1a437@nixpkgs.nixlore.dev>
In-Reply-To: <193918@nixpkgs.nixlore.dev>
References: <193918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193918/commits/47de66b1a437c8dbef29b03be51dedb2274d0006
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 5575e9577029..6c666ea375e5 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -622,6 +622,16 @@ rec {
   dontRecurseIntoAttrs =
     attrs: attrs // { recurseForDerivations = false; };
 
+  /* `unionOfDisjoint x y` is equal to `x // y // z` where the
+     attrnames in `z` are the intersection of the attrnames in `x` and
+     `y`, and all values `assert` with an error message */
+  unionOfDisjoint = x: y:
+    x // (mapAttrs
+      (name: val:
+        if hasAttr name x
+        then builtins.throw "attribute collision: ${name}"
+        else val) y);
+
   /*** deprecated stuff ***/
 
   zipWithNames = zipAttrsWithNames;
