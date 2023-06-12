From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/top-level: Improve crossSystem equality early on
Date: Mon, 12 Jun 2023 21:24:26 +0000
Message-ID: <237427.patch.87c34c6f266c@nixpkgs.nixlore.dev>
In-Reply-To: <237427@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427/commits/87c34c6f266caacd11dd619c8275b9e78484007e
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround that lets us use `==` on systems despite the
functions that would make `==` always return `false` if a
workaround like this is not applied.

The real solution is to either use `lib.systems.equals` for all
such comparisons, or to remove all functions from the elaborated
systems.
---
 pkgs/top-level/default.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index ba00e78ce2e6..addf7b39a8c9 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -60,11 +60,24 @@ in let
 
   localSystem = lib.systems.elaborate args.localSystem;
 
-  # Condition preserves sharing which in turn affects equality.
+  # Condition preserves sharing which in turn improves equality within this Nixpkgs.
+  #
+  # Use `lib.systems.equals` to compare systems.
   crossSystem =
-    if crossSystem0 == null || crossSystem0 == args.localSystem
-    then localSystem
-    else lib.systems.elaborate crossSystem0;
+    if crossSystem0 == null || lib.systems.equals crossSystem0 args.localSystem
+    then
+      # This makes `crossSystem == localSystem` so that comparisons with `==`
+      # work **in the context of this single Nixpkgs invocation**.
+      #
+      # Equality is still broken when comparing between two Nixpkgs instances:
+      #
+      #      (import <nixpkgs> {}).stdenv.hostPlatform
+      #   != (import <nixpkgs> {}).stdenv.hostPlatform
+      localSystem
+    else
+      # It's a truly different system, so no significant equality problems.
+      # We only have to elaborate it, just like we did for localSystem above.
+      lib.systems.elaborate crossSystem0;
 
   # Allow both:
   # { /* the config */ } and
