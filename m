From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.fixedPoints.extends: Refactor implementation and document arguments
Date: Wed, 09 Aug 2023 22:27:51 +0000
Message-ID: <248220.patch.149a793c07e0@nixpkgs.nixlore.dev>
In-Reply-To: <248220@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220/commits/149a793c07e07965c8941658e59056d11a010668
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Better names:
  - self -> final
  - super -> prev
  - rattrs -> f
  - f -> overlay
- Add documentation to the function arguments
- Add some spacing
---
 lib/fixed-points.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 8b76d2010e93..9020fa5f3555 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -129,7 +129,20 @@ rec {
       fix (extends (final: prev: { c = final.a + final.b; }) f)
       => { a = 1; b = 3; c = 4; }
   */
-  extends = f: rattrs: self: let super = rattrs self; in super // f self super;
+  extends =
+    # The overlay to apply to the fixed-point function
+    overlay:
+    # The fixed-point function
+    f:
+    # Wrap with parenthesis to prevent nixdoc from rendering the `final` argument in the documentation
+    # The result should be thought of as a function, the argument of that function is not an argument to `extends` itself
+    (
+      final:
+      let
+        prev = f final;
+      in
+      prev // overlay final prev
+    );
 
   /*
     Compose two extending functions of the type expected by 'extends'
