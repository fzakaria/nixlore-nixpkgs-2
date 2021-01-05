From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sympy: 1.6.2 -> 1.7.1
Date: Tue, 05 Jan 2021 14:47:41 +0000
Message-ID: <107663.c754680223@nixpkgs.nixlore.dev>
In-Reply-To: <107663@nixpkgs.nixlore.dev>
References: <107663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107663#issuecomment-754680223
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Edit: I submitted a PR with this change to your fork)

According to https://trac.sagemath.org/ticket/30985, you probably need to apply a small patch available at https://git.sagemath.org/sage.git/patch?id2=b16b6b5b0c815482560b00d12f7e528d7aab1dcd&id=de5d173ede03cd4932661dbafaf1e02f927f64d1. Typically you would use the `fetchSageDiff` function, but since the patch does not apply cleanly to the 9.2 branch, here's an untested rebased version that you can add to the patch list at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/sage/sage-src.nix#L95
```diff
diff --git a/src/sage/interfaces/sympy.py b/src/sage/interfaces/sympy.py
index cc35a42a9f..6e577d5d8d 100644
--- a/src/sage/interfaces/sympy.py
+++ b/src/sage/interfaces/sympy.py
@@ -397,7 +397,7 @@ def _sympysage_rf(self):
         sage: from sympy import Symbol, rf
         sage: _ = var('x, y')
         sage: rfxy = rf(Symbol('x'), Symbol('y'))
-        sage: assert rising_factorial(x,y)._sympy_() == rfxy.rewrite('gamma')
+        sage: assert rising_factorial(x,y)._sympy_() == rfxy.rewrite('gamma', piecewise=False)
         sage: assert rising_factorial(x,y) == rfxy._sage_()
     """
     from sage.arith.all import rising_factorial
diff --git a/src/sage/symbolic/expression.pyx b/src/sage/symbolic/expression.pyx
index 7c18ec1efa..c2619ac42d 100644
--- a/src/sage/symbolic/expression.pyx
+++ b/src/sage/symbolic/expression.pyx
@@ -955,7 +955,7 @@ cdef class Expression(CommutativeRingElement):
             sage: unicode_art(13 - I)
             13 - ⅈ
             sage: unicode_art(1.3 - I)
-            1.3 - 1.0⋅ⅈ
+            1.3 - ⅈ
             sage: unicode_art(cos(I))
             cosh(1)
```
Let me know if you encounter any issues.
