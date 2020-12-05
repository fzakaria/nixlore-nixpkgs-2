From: "Alex Brandt" <alunduil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/trivial: Move pipe note into pipe documentation.
Date: Sat, 05 Dec 2020 14:50:03 +0000
Message-ID: <105984.patch.45e89cfef6ae@nixpkgs.nixlore.dev>
In-Reply-To: <105984@nixpkgs.nixlore.dev>
References: <105984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105984/commits/45e89cfef6aecf3ba1f24fdd20389376f41cf2d4
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is a little weird.  The note at the end of the pipe function is
being picked up by the documentation generator and being used as the
documentation for the concat function (see the 20.09 manual for a cross
reference).  By moving this note into the documentation comment for
pipe, we solve two issues:

1. the note being listed under concat where it doesn't belong
2. the documentation for concat actually being exposed in the manual

If this isn't the desired solution we'll have to look into how
documentation is generated and see if there is a bug in that system
instead, but I like the clarity of this solution.
---
 lib/trivial.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 268f39d32103..f9c2d509e17f 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -57,15 +57,15 @@ rec {
      The output type of each function has to be the input type
      of the next function, and the last function returns the
      final value.
-  */
-  pipe = val: functions:
-    let reverseApply = x: f: f x;
-    in builtins.foldl' reverseApply val functions;
-  /* note please don’t add a function like `compose = flip pipe`.
+
+     note please don’t add a function like `compose = flip pipe`.
      This would confuse users, because the order of the functions
      in the list is not clear. With pipe, it’s obvious that it
      goes first-to-last. With `compose`, not so much.
   */
+  pipe = val: functions:
+    let reverseApply = x: f: f x;
+    in builtins.foldl' reverseApply val functions;
 
   ## Named versions corresponding to some builtin operators.
 
