From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: Bracket the nested type descriptions for easier reading
Date: Sun, 03 Jul 2022 12:49:52 +0000
Message-ID: <180007.patch.de79316c6cc1@nixpkgs.nixlore.dev>
In-Reply-To: <180007@nixpkgs.nixlore.dev>
References: <180007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180007/commits/de79316c6cc164e6325e0f32d5040fe0b3a5e36c
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Type descriptions were constructed in a way that did not make the
nesting clear. Example:

lazy attribute set of lazy attribute set of string or boolean or
signed integer or list of string or boolean or signed integer or lazy
attribute set of string or boolean or signed integer or list of string
or boolean or signed integer

possible readings:

(lazy attribute set of (lazy attribute set of string)) or boolean or
signed integer or list of string or boolean or signed integer or lazy
attribute set of string or boolean or signed integer or list of string
or boolean or signed integer

lazy attribute set of ((lazy attribute set of (string or boolean)) or
signed integer or list of string or boolean or signed integer or lazy
attribute set of string or boolean or signed integer or list of string
or boolean or signed integer)

Just to name a few.

Now we just put every nested type into parens, which should make it
possible to decipher the output.
---
 lib/tests/modules.sh |  4 ++--
 lib/types.nix        | 14 +++++++-------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index c92cc62023b5..868dd80a6acf 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -153,7 +153,7 @@ checkConfigOutput '^true$' "$@" ./define-module-check.nix
 # Check coerced value.
 checkConfigOutput '^"42"$' config.value ./declare-coerced-value.nix
 checkConfigOutput '^"24"$' config.value ./declare-coerced-value.nix ./define-value-string.nix
-checkConfigError 'A definition for option .* is not.*string or signed integer convertible to it.*. Definition values:\n\s*- In .*: \[ \]' config.value ./declare-coerced-value.nix ./define-value-list.nix
+checkConfigError 'A definition for option .* is not.*\(string\) or \(signed integer\) convertible to it.*. Definition values:\n\s*- In .*: \[ \]' config.value ./declare-coerced-value.nix ./define-value-list.nix
 
 # Check coerced value with unsound coercion
 checkConfigOutput '^12$' config.value ./declare-coerced-value-unsound.nix
@@ -326,7 +326,7 @@ checkConfigOutput "bar" config.priorities ./raw.nix
 
 ## Option collision
 checkConfigError \
-  'The option .set. in module .*/declare-set.nix. would be a parent of the following options, but its type .attribute set of signed integer. does not support nested options.\n\s*- option[(]s[)] with prefix .set.enable. in module .*/declare-enable-nested.nix.' \
+  'The option .set. in module .*/declare-set.nix. would be a parent of the following options, but its type .attribute set of \(signed integer\). does not support nested options.\n\s*- option[(]s[)] with prefix .set.enable. in module .*/declare-enable-nested.nix.' \
   config.set \
   ./declare-set.nix ./declare-enable-nested.nix
 
diff --git a/lib/types.nix b/lib/types.nix
index 354714b28733..dc631430d32f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -397,7 +397,7 @@ rec {
 
     listOf = elemType: mkOptionType rec {
       name = "listOf";
-      description = "list of ${elemType.description}";
+      description = "list of (${elemType.description})";
       check = isList;
       merge = loc: defs:
         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
@@ -420,13 +420,13 @@ rec {
     nonEmptyListOf = elemType:
       let list = addCheck (types.listOf elemType) (l: l != []);
       in list // {
-        description = "non-empty " + list.description;
+        description = "non-empty (${list.description})";
         emptyValue = { }; # no .value attr, meaning unset
       };
 
     attrsOf = elemType: mkOptionType rec {
       name = "attrsOf";
-      description = "attribute set of ${elemType.description}";
+      description = "attribute set of (${elemType.description})";
       check = isAttrs;
       merge = loc: defs:
         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
@@ -449,7 +449,7 @@ rec {
     # error that it's not defined. Use only if conditional definitions don't make sense.
     lazyAttrsOf = elemType: mkOptionType rec {
       name = "lazyAttrsOf";
-      description = "lazy attribute set of ${elemType.description}";
+      description = "lazy attribute set of (${elemType.description})";
       check = isAttrs;
       merge = loc: defs:
         zipAttrsWith (name: defs:
@@ -522,7 +522,7 @@ rec {
 
     functionTo = elemType: mkOptionType {
       name = "functionTo";
-      description = "function that evaluates to a(n) ${elemType.description}";
+      description = "function that evaluates to a(n) (${elemType.description})";
       check = isFunction;
       merge = loc: defs:
         fnArgs: (mergeDefinitions (loc ++ [ "[function body]" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
@@ -727,7 +727,7 @@ rec {
     # Either value of type `t1` or `t2`.
     either = t1: t2: mkOptionType rec {
       name = "either";
-      description = "${t1.description} or ${t2.description}";
+      description = "(${t1.description}) or (${t2.description})";
       check = x: t1.check x || t2.check x;
       merge = loc: defs:
         let
@@ -765,7 +765,7 @@ rec {
           coercedType.description})";
       mkOptionType rec {
         name = "coercedTo";
-        description = "${finalType.description} or ${coercedType.description} convertible to it";
+        description = "(${finalType.description}) or (${coercedType.description}) convertible to it";
         check = x: (coercedType.check x && finalType.check (coerceFunc x)) || finalType.check x;
         merge = loc: defs:
           let
