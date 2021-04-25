From: "Dusk Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] lib/customisation: introduce makeScope'
Date: Sun, 25 Apr 2021 05:11:28 +0000
Message-ID: <120578.patch.e5caedc250b0@nixpkgs.nixlore.dev>
In-Reply-To: <120578@nixpkgs.nixlore.dev>
References: <120578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120578/commits/e5caedc250b003e8b6e500e49ac0809d90a6606f
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like `makeScope`, but with a `makeScopeWithSplicing`-style interface,
since that uses proper `overrideScope`. For use in new code, or wherever
we can actually switch from `overrideScope'` to `overrideScope`.
---
 lib/customisation.nix | 20 ++++++++++++++++++--
 lib/default.nix       |  2 +-
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 37a7951896b0..695ebd5444e0 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -217,8 +217,24 @@ rec {
         };
     in self;
 
-  /* Like the above, but aims to support cross compilation. It's still ugly, but
-     hopefully it helps a little bit. */
+  /* Like `makeScope`, but with a non-deprecated `overrideScope`.
+     A bridge between original `makeScope` and `makeScopeWithSplicing`.
+  */
+  makeScope' = newScope: f:
+    let
+      self = f self // {
+        newScope = scope: newScope (self // scope);
+        callPackage = self.newScope {};
+        overrideScope = g: makeScope'
+          newScope
+          (lib.fixedPoints.extends g f);
+        packages = f;
+      };
+    in self;
+
+  /* Like `makeScope'`, but aims to support cross compilation.
+     It's still ugly, but hopefully it helps a little bit.
+  */
   makeScopeWithSplicing = splicePackages: newScope: otherSplices: keep: f:
     let
       spliced = splicePackages {
diff --git a/lib/default.nix b/lib/default.nix
index 50320669e280..42047a9f6891 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -101,7 +101,7 @@ let
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (self.customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
-      makeScope makeScopeWithSplicing;
+      makeScope makeScope' makeScopeWithSplicing;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
       hiPrioSet;
