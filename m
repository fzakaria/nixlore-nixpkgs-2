From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.stringLike: init
Date: Wed, 20 Sep 2023 20:03:39 +0000
Message-ID: <256353.patch.4beddb9f7396@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353/commits/4beddb9f7396f811d67757591c26be386df82807
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                                 | 10 ++++++++++
 lib/tests/modules/types.nix                          | 10 ++++++++++
 lib/types.nix                                        |  8 ++++++++
 nixos/doc/manual/development/option-types.section.md |  6 ++++++
 4 files changed, 34 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 93fb1df93327..1d626d53a9f8 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -101,6 +101,16 @@ checkConfigError 'A definition for option .* is not of type .path in the Nix sto
 checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: ".*/store/.links"' config.pathInStore.bad4 ./types.nix
 checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: "/foo/bar"' config.pathInStore.bad5 ./types.nix
 
+# types.stringLike
+checkConfigOutput '^"foo"$' config.stringLike.ok1 ./types.nix
+checkConfigOutput '^/foo/bar$' config.stringLike.ok2 ./types.nix
+checkConfigOutput '^{ outPath = "/foo/bar"; }$' config.stringLike.ok3 ./types.nix
+checkConfigOutput '^{ __toString = <CODE>; value = 42; }$' config.stringLike.ok4 ./types.nix
+checkConfigError 'A definition for option .* is not of type .string-like.\. Definition values:\n\s*- In .*: 42' config.stringLike.bad1 ./types.nix
+checkConfigError 'A definition for option .* is not of type .string-like.\. Definition values:\n\s*- In .*:\s*[\n\s*"foo"\s*]' config.stringLike.bad2 ./types.nix
+checkConfigError 'A definition for option .* is not of type .string-like.\. Definition values:\n\s*- In .*: <function>' config.stringLike.bad3 ./types.nix
+checkConfigError 'A definition for option .* is not of type .string-like.\. Definition values:\n\s*- In .*:\s*{\s*value = 42;\s*}' config.stringLike.bad4 ./types.nix
+
 # Check boolean option.
 checkConfigOutput '^false$' config.enable ./declare-enable.nix
 checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*: true' config.enable ./define-enable.nix
diff --git a/lib/tests/modules/types.nix b/lib/tests/modules/types.nix
index 7c43a6819e0e..3f56ad6e5d04 100644
--- a/lib/tests/modules/types.nix
+++ b/lib/tests/modules/types.nix
@@ -10,6 +10,7 @@ in
 {
   options = {
     pathInStore = mkOption { type = types.lazyAttrsOf types.pathInStore; };
+    stringLike = mkOption { type = types.lazyAttrsOf types.stringLike; };
   };
   config = {
     pathInStore.ok1 = "${storeDir}/0lz9p8xhf89kb1c1kk6jxrzskaiygnlh-bash-5.2-p15.drv";
@@ -20,5 +21,14 @@ in
     pathInStore.bad3 = "${storeDir}/";
     pathInStore.bad4 = "${storeDir}/.links"; # technically true, but not reasonable
     pathInStore.bad5 = "/foo/bar";
+
+    stringLike.ok1 = "foo";
+    stringLike.ok2 = /foo/bar;
+    stringLike.ok3 = { outPath = "/foo/bar"; };
+    stringLike.ok4 = { value = 42; __toString = self: toString self.value; };
+    stringLike.bad1 = 42;
+    stringLike.bad2 = [ "foo" ];
+    stringLike.bad3 = _: 42;
+    stringLike.bad4 = { value = 42; };
   };
 }
diff --git a/lib/types.nix b/lib/types.nix
index 5ffbecda5db3..e09a7b2609bf 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -434,6 +434,14 @@ rec {
     commas = separatedString ",";
     envVar = separatedString ":";
 
+    stringLike = mkOptionType {
+      name = "stringLike";
+      description = "string-like";
+      descriptionClass = "noun";
+      check = isStringLike;
+      merge = mergeEqualOption;
+    };
+
     # Deprecated; should not be used because it quietly concatenates
     # strings, which is usually not what you want.
     # We use a lib.warn because `deprecationMessage` doesn't trigger in nested types such as `attrsOf string`
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 44bb3b4782e1..8cfe40d37dae 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -201,6 +201,12 @@ merging is handled.
     definitions cannot be merged. The regular expression is processed
     using `builtins.match`.
 
+`types.stringLike`
+
+:   A string-like value that can be used without explicit conversion in
+    string interpolations and in most functions that expect a string.
+    This is the type version of `lib.isStringLike`.
+
 ## Submodule types {#sec-option-types-submodule}
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
