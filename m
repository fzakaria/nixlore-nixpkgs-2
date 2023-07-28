From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.fixedPoints.extends: document order of invocation
Date: Fri, 28 Jul 2023 04:11:28 +0000
Message-ID: <245825.patch.db2e3b0a488f@nixpkgs.nixlore.dev>
In-Reply-To: <245825@nixpkgs.nixlore.dev>
References: <245825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245825/commits/db2e3b0a488f4cc32299571f14f7e4f514dd5369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description for lib.fixedPoints.extends is very hard to
understand.  I read it a few times trying to figure out "in what
order are its arguments applied by the resulting function?" and
couldn't figure that out.  So I added the answer to that question in
a comment.

I don't think the allusion to Java is particularly helpful.
---
 lib/fixed-points.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index a63f349b713d..7250a734d03e 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -75,6 +75,10 @@ rec {
     Java. It may seem counter-intuitive to have the "base class" as the second
     argument, but it's nice this way if several uses of `extends` are cascaded.
 
+    In other words, the argument order for `extends g f` is the same as `g ∘ f`
+    in [mathematics](https://en.wikipedia.org/wiki/Function_composition) -- in
+    both cases the resulting function will perform `f` first, then perform `g`.
+
     To get a better understanding how `extends` turns a function with a fix
     point (the package set we start with) into a new function with a different fix
     point (the desired packages set) lets just see, how `extends g f`
