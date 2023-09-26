From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP lib.types.{record,fix}, deconstructing submodule
Date: Tue, 26 Sep 2023 22:04:54 +0000
Message-ID: <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
In-Reply-To: <257511@nixpkgs.nixlore.dev>
References: <257511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257511/commits/c76510919e377ec42d0d80a2d33e77f94dcc0140
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          | 29 +++++++
 .../modules/declare-record-bad-default.nix    | 25 ++++++
 lib/tests/modules/declare-record-wildcard.nix | 24 ++++++
 lib/tests/modules/declare-record.nix          | 25 ++++++
 .../modules/define-record-alice-prefs.nix     |  9 ++
 lib/tests/modules/define-record-alice.nix     |  6 ++
 lib/tests/modules/define-record-bob.nix       |  6 ++
 lib/tests/modules/define-record-mallory.nix   |  6 ++
 lib/tests/modules/fixpoint.nix                | 27 ++++++
 lib/types.nix                                 |  4 +-
 lib/types/fix.nix                             | 29 +++++++
 lib/types/record.nix                          | 86 +++++++++++++++++++
 12 files changed, 275 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/declare-record-bad-default.nix
 create mode 100644 lib/tests/modules/declare-record-wildcard.nix
 create mode 100644 lib/tests/modules/declare-record.nix
 create mode 100644 lib/tests/modules/define-record-alice-prefs.nix
 create mode 100644 lib/tests/modules/define-record-alice.nix
 create mode 100644 lib/tests/modules/define-record-bob.nix
 create mode 100644 lib/tests/modules/define-record-mallory.nix
 create mode 100644 lib/tests/modules/fixpoint.nix
 create mode 100644 lib/types/fix.nix
 create mode 100644 lib/types/record.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 93fb1df93327..03fdc2daf254 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -64,6 +64,33 @@ checkConfigError() {
     fi
 }
 
+# record field
+checkConfigOutput '^"Alice"$' config.people.alice.name ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+checkConfigOutput '^2019$' config.people.bob.nixerSince ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+
+# record field type error
+checkConfigError 'A definition for option .people.mallory.nixerSince. is not of type .signed integer.. Definition values' config.people.mallory.nixerSince ./declare-record.nix ./define-record-mallory.nix
+checkConfigError 'define-record-mallory.nix.: "beginning of time"' config.people.mallory.nixerSince ./declare-record.nix ./define-record-mallory.nix
+
+# record field default
+checkConfigOutput '^true$' config.people.bob.isCool ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+
+# record field bad default definition
+checkConfigError 'In .the default value of option people.mallory.: "yeah"' config.people.mallory.isCool ./declare-record-bad-default.nix ./define-record-mallory.nix
+checkConfigError 'A definition for option .people.mallory.isCool. is not of type .boolean.. Definition values:' config.people.mallory.isCool ./declare-record-bad-default.nix ./define-record-mallory.nix
+
+# record field works in presence of wildcard
+checkConfigOutput '^2016$' config.people.alice.nixerSince ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
+
+# record wildcard field
+checkConfigOutput '^true$' config.people.alice.mechKeyboard ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
+
+
+# fix
+checkConfigOutput '"bobby"' config.people.lilbob.name ./fixpoint.nix
+
+if false; then
+
 # Shorthand meta attribute does not duplicate the config
 checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
@@ -462,6 +489,8 @@ checkConfigOutput '^34|23$' options.submoduleLine34.declarationPositions.1.line
 # nested options work
 checkConfigOutput '^30$' options.nested.nestedLine30.declarationPositions.0.line ./declaration-positions.nix
 
+fi
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/declare-record-bad-default.nix b/lib/tests/modules/declare-record-bad-default.nix
new file mode 100644
index 000000000000..8e885debc9f9
--- /dev/null
+++ b/lib/tests/modules/declare-record-bad-default.nix
@@ -0,0 +1,25 @@
+{ lib, ... }:
+
+let
+  inherit (lib) mkOption types;
+
+  person = types.record {
+    fields = {
+      nixerSince = mkOption {
+        type = types.int;
+      };
+      name = mkOption {
+        type = types.str;
+      };
+      isCool = mkOption {
+        type = types.bool;
+        default = "yeah";
+      };
+    };
+  };
+
+in {
+  options.people = mkOption {
+    type = types.attrsOf person;
+  };
+}
diff --git a/lib/tests/modules/declare-record-wildcard.nix b/lib/tests/modules/declare-record-wildcard.nix
new file mode 100644
index 000000000000..42b82a57fee7
--- /dev/null
+++ b/lib/tests/modules/declare-record-wildcard.nix
@@ -0,0 +1,24 @@
+{ lib, ... }:
+
+let
+  inherit (lib) mkOption types;
+
+  person = types.record {
+    fields = {
+      nixerSince = mkOption {
+        type = types.int;
+      };
+      name = mkOption {
+        type = types.str;
+      };
+    };
+    wildcard = mkOption {
+      type = types.bool;
+    };
+  };
+
+in {
+  options.people = mkOption {
+    type = types.attrsOf person;
+  };
+}
diff --git a/lib/tests/modules/declare-record.nix b/lib/tests/modules/declare-record.nix
new file mode 100644
index 000000000000..26b0a359a8ee
--- /dev/null
+++ b/lib/tests/modules/declare-record.nix
@@ -0,0 +1,25 @@
+{ lib, ... }:
+
+let
+  inherit (lib) mkOption types;
+
+  person = types.record {
+    fields = {
+      nixerSince = mkOption {
+        type = types.int;
+      };
+      name = mkOption {
+        type = types.str;
+      };
+      isCool = mkOption {
+        type = types.bool;
+        default = true;
+      };
+    };
+  };
+
+in {
+  options.people = mkOption {
+    type = types.attrsOf person;
+  };
+}
diff --git a/lib/tests/modules/define-record-alice-prefs.nix b/lib/tests/modules/define-record-alice-prefs.nix
new file mode 100644
index 000000000000..9cf326d1dcc3
--- /dev/null
+++ b/lib/tests/modules/define-record-alice-prefs.nix
@@ -0,0 +1,9 @@
+{ lib, ... }: {
+  people.alice = {
+    nixerSince = 2016;
+    name = "Alice";
+    hiRes = true;
+    mechKeyboard = true;
+    spiders = false;
+  };
+}
diff --git a/lib/tests/modules/define-record-alice.nix b/lib/tests/modules/define-record-alice.nix
new file mode 100644
index 000000000000..f36ad37f7162
--- /dev/null
+++ b/lib/tests/modules/define-record-alice.nix
@@ -0,0 +1,6 @@
+{
+  people.alice = {
+    nixerSince = 2016;
+    name = "Alice";
+  };
+}
\ No newline at end of file
diff --git a/lib/tests/modules/define-record-bob.nix b/lib/tests/modules/define-record-bob.nix
new file mode 100644
index 000000000000..e7ac9c422ffa
--- /dev/null
+++ b/lib/tests/modules/define-record-bob.nix
@@ -0,0 +1,6 @@
+{
+  people.bob = {
+    nixerSince = 2019;
+    name = "Bob";
+  };
+}
\ No newline at end of file
diff --git a/lib/tests/modules/define-record-mallory.nix b/lib/tests/modules/define-record-mallory.nix
new file mode 100644
index 000000000000..88f50916b64f
--- /dev/null
+++ b/lib/tests/modules/define-record-mallory.nix
@@ -0,0 +1,6 @@
+{
+  people.mallory = {
+    nixerSince = "beginning of time";
+    name = "Bobby";
+  };
+}
\ No newline at end of file
diff --git a/lib/tests/modules/fixpoint.nix b/lib/tests/modules/fixpoint.nix
new file mode 100644
index 000000000000..c4e5d174bd2e
--- /dev/null
+++ b/lib/tests/modules/fixpoint.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+let
+  inherit (lib) types mkOption;
+
+  person = types.record {
+    fields = {
+      name = mkOption { type = lib.types.str; };
+      age = mkOption { type = lib.types.int; };
+    };
+  };
+
+  bobber = { value }: {
+    name = if value.age < 10 then "bobby" else "bob";
+  };
+in
+{
+  options = {
+    people = mkOption {
+      type = types.attrsOf (types.fix person);
+      default = {};
+    };
+  };
+  config = {
+    people.bob = lib.mkMerge [ { age = 23; } bobber ];
+    people.lilbob = lib.mkMerge [ { age = 3; } bobber ];
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 5ffbecda5db3..99f54265b938 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -913,7 +913,9 @@ rec {
     # Augment the given type with an additional type check function.
     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
 
-  };
+  }
+  // import ./types/fix.nix { inherit lib; }
+  // import ./types/record.nix { inherit lib; };
 };
 
 in outer_types // outer_types.types
diff --git a/lib/types/fix.nix b/lib/types/fix.nix
new file mode 100644
index 000000000000..3c4528bc007e
--- /dev/null
+++ b/lib/types/fix.nix
@@ -0,0 +1,29 @@
+{ lib }:
+
+let
+  inherit (lib) toFunction mkOptionType
+    optionDescriptionPhrase isFunction mergeDefinitions defaultFunctor;
+
+  # TODO: should this be a type or a "property"? (i.e. one of `mkIf`, `mkMerge`, etc)
+  fix = t: mkOptionType {
+    name = "fixpoint of ${t.name}";
+    description = t.description;
+    descriptionClass = "composite";
+    check = v: isFunction v || t.check v;
+    merge = loc: defs:
+      let
+        # TODO: facilities elsewhere for wiring `options` and/or other "meta" info into this.
+        args = { value = r; };
+        r = (mergeDefinitions loc t (map (fn: { inherit (fn) file; value = toFunction fn.value args; }) defs)).mergedValue;
+      in r;
+    getSubOptions = prefix: t.getSubOptions prefix;
+    getSubModules = t.getSubModules;
+    substSubModules = m: fix (t.substSubModules m);
+    functor = defaultFunctor "fix" // { inherit t; };
+    nestedTypes.t = t;
+  };
+
+in
+{
+  inherit fix;
+}
diff --git a/lib/types/record.nix b/lib/types/record.nix
new file mode 100644
index 000000000000..e061b27f6d7b
--- /dev/null
+++ b/lib/types/record.nix
@@ -0,0 +1,86 @@
+{ lib }:
+
+let
+  inherit (lib)
+    mapAttrs zipAttrsWith removeAttrs attrNames showOption
+    mergeDefinitions mkOptionType isAttrs
+    ;
+
+  record = args@{ fields, wildcard ? null }:
+    let
+      fields =
+        mapAttrs
+          (name: value: 
+            if value._type or null != "option"
+            then throw "Record field `${lib.escapeNixIdentifier name}` must be declared with `mkOption`."
+            else if value?apply then throw "In field ${lib.escapeNixIdentifier name} records do not support options with `apply`"
+            else if value?readOnly then throw "In field ${lib.escapeNixIdentifier name} records do not support options with `readOnly`"
+            else value)
+          args.fields;
+      wildcard =
+        if args.wildcard or null == null
+        then null
+        else if args.wildcard._type or null != "option"
+        then throw "Record wildcard must be declared with `mkOption`."
+        else if args.wildcard?apply
+        then throw "Records do not support options with `apply`, but wildcard has `apply`."
+        else args.wildcard;
+    in
+    mkOptionType {
+      name = "record";
+      description = if wildcard == null then "record" else "open record of ${wildcard.description}";
+      descriptionClass = if wildcard == null then "noun" else "composite";
+      check = isAttrs;
+      merge = loc: defs:
+        let
+          data = zipAttrsWith
+            (name: values: values)
+            (map
+              (def: mapAttrs (_fieldName: fieldValue: { inherit (def) file; value = fieldValue; }) def.value)
+              defs);
+          requiredFieldValues =
+            mapAttrs
+              (fieldName: fieldOption:
+                builtins.addErrorContext ("while evaluating the field `${fieldName}' of option `${showOption loc}'") (
+                  (mergeDefinitions
+                    (loc ++ [fieldName])
+                    fieldOption.type
+                    (data.${fieldName} or [] ++
+                      (if fieldOption?default
+                      then [{ value = fieldOption.default; file = "the default value of option ${showOption loc}"; }]
+                      else []))
+                  ).mergedValue
+                )
+              )
+              fields;
+          extraData = removeAttrs data (attrNames fields);
+        in
+          if wildcard == null
+          then
+            if extraData == {}
+            then requiredFieldValues
+            else throw "A definition for option `${showOption loc}' has an unknown field."
+          else
+            requiredFieldValues //
+              mapAttrs
+                (fieldName: fieldDefs:
+                  builtins.addErrorContext ("while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'") (
+                    (mergeDefinitions
+                      (loc ++ [fieldName])
+                      wildcard.type
+                      fieldDefs
+                    ).mergedValue
+                  )
+                )
+                extraData;
+      nestedTypes = fields // {
+        # potential collision with `_wildcard` field
+        _wildcard = wildcard;
+      };
+    };
+
+in
+# public
+{
+  inherit record;
+}
