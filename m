From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: Add postTransform
Date: Thu, 10 Mar 2022 20:04:54 +0000
Message-ID: <163601.patch.e3a86b20b4d3@nixpkgs.nixlore.dev>
In-Reply-To: <163601@nixpkgs.nixlore.dev>
References: <163601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163601/commits/e3a86b20b4d39e10d465ba03aa3e784a2d4d29d8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  3 ++
 .../modules/declare-transformed-value.nix     | 10 +++++++
 lib/types.nix                                 | 30 +++++++++++++++++++
 3 files changed, 43 insertions(+)
 create mode 100644 lib/tests/modules/declare-transformed-value.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index e4bb7ad21900..c3626220fae7 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -153,6 +153,9 @@ checkConfigOutput '^12$' config.value ./declare-coerced-value-unsound.nix
 checkConfigError 'A definition for option .* is not of type .*. Definition values:\n\s*- In .*: "1000"' config.value ./declare-coerced-value-unsound.nix ./define-value-string-bigint.nix
 checkConfigError 'json.exception.parse_error' config.value ./declare-coerced-value-unsound.nix ./define-value-string-arbitrary.nix
 
+# Check transformed value
+checkConfigOutput '^"42"$' config.value ./declare-transformed-value.nix
+
 # Check mkAliasOptionModule.
 checkConfigOutput '^true$' config.enable ./alias-with-priority.nix
 checkConfigOutput '^true$' config.enableAlias ./alias-with-priority.nix
diff --git a/lib/tests/modules/declare-transformed-value.nix b/lib/tests/modules/declare-transformed-value.nix
new file mode 100644
index 000000000000..12b76849d4f3
--- /dev/null
+++ b/lib/tests/modules/declare-transformed-value.nix
@@ -0,0 +1,10 @@
+{ lib, ... }:
+
+{
+  options = {
+    value = lib.mkOption {
+      default = 42;
+      type = lib.types.postTransform builtins.toString lib.types.int;
+    };
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 3fcac9c31b31..217ba50a5009 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -742,6 +742,36 @@ rec {
     # Augment the given type with an additional type check function.
     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
 
+    # Apply a function after merging.
+    #
+    # A safe alternative to `t // { merge = f t.merge; }` that refuses to be
+    # forgotten by type merging.
+    #
+    # Try to avoid post-composing functions to types, because it does not
+    # support type merging and may hide information that could be relevant for
+    # other modules and for debugging.
+    #
+    # However, if you do need to post-compose a function to a type, use this
+    # combinator, as it won't cause the post-composition to be forgotten by
+    # the type merging algorithm; a problem which occurs with `//`-based
+    # type modifications on type-mergeable types.
+    #
+    # One known use case is usage inside `freeformType`, where the freeform
+    # values are deprecated and need special treatment.
+    postTransform = f: type: mkOptionType {
+      name = "postTransform";
+      description = "transformed ${type.description}";
+      check = type.check;
+      merge = loc: defs: f (type.merge loc defs);
+      nestedTypes.type = type;
+      # Does not support type-merging, as functions do not compose commutatively.
+      # That said, we could treat null as the identity function and treat
+      # it specially, as it does compose.
+      # However, that does not solve the problem that we can't type-merge a
+      # `postTransform $x` and an `$x`, as one may expect to be able to.
+      # For the best ux, postTransform should probably get special treatment
+      # in the type merging algorithm.
+    };
   };
 };
 
