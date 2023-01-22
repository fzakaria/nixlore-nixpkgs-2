From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib/systems: add doublesFromPattern(s)
Date: Sun, 22 Jan 2023 23:25:31 +0000
Message-ID: <212188.patch.5b0efc95ad41@nixpkgs.nixlore.dev>
In-Reply-To: <212188@nixpkgs.nixlore.dev>
References: <212188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212188/commits/5b0efc95ad41115a7a8a79f8038c747ac6ae9915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 78ccd50ba79a..3482b87efc66 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -27,6 +27,25 @@ rec {
     let removeFunctions = a: lib.filterAttrs (_: v: !builtins.isFunction v) a;
     in a: b: removeFunctions a == removeFunctions b;
 
+  # This function returns the elements of `systems.doubles.all`
+  # which match its argument, which can be either a pattern (see
+  # `lib.systems.inspect.patterns`) or a nix-double string.  It is
+  # used mainly for backward compatibility with existing code that
+  # expects `meta.{bad,hydra,""}platforms` to be a list of strings.
+  doublesFromPattern = pattern:
+    if lib.isString pattern
+    then [pattern]
+    else lib.filter
+      (double: lib.meta.platformMatch (elaborate double) pattern)
+      doubles.all;
+
+  # like above, but applied to a (disjunctive) list, with some
+  # optimizations for common cases on Hydra
+  doublesFromPatterns = patterns:
+    if lib.all lib.isString patterns
+    then patterns
+    else lib.concatMap doublesFromPattern patterns;
+
   /* List of all Nix system doubles the nixpkgs flake will expose the package set
      for. All systems listed here must be supported by nixpkgs as `localSystem`.
 
