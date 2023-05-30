From: "hugosenari" <hugosenari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib.simpleOptions: new function to simplify options declaration
Date: Tue, 30 May 2023 11:37:06 +0000
Message-ID: <234990.patch.aed3ed62fe7d@nixpkgs.nixlore.dev>
In-Reply-To: <234990@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990/commits/aed3ed62fe7d7fca39a3df4378f4220d5da82eff
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Summary**

Declarative options function to make easier define new options.

**Motivation**

Inspired by Eelco Dolstra talk of NixCon 2020¹ and @DavHau pkgs-modules²
project and my own user experince, I could say that modules are fun but define new
options aren't. And maybe is the reason for some `extraOptions`, lack of
typing in NixOS Modules³.

**Detailed design**

Define a new fluent interface for options definition where no function
call is required for most common cases (type, listOf, attrOf, options).

Create a helper function that translates this new (experimental)
interface so no initial retro compatibility problem (except function not
available) is created.

**Drawbacks**

"I think the module system already has too much syntax sugar. Every time you add syntax sugar, you introduce at least one corner case." - @roberth
"Furthermore, you obfuscate the original data model. You might flatten the very start of the learning curve, but a newcomer will have learned the wrong thing, and still needs to learn the original syntax before they become proficient." - @roberth

**Alternatives**

Implement a [nickel-nix](https://github.com/nickel-lang/nickel-nix)
modules translator.

**Future work**

Should we have other types like `oneOf`

**TODO**:

- [ ] Configure tests (we have teste cases but aren't configured)
- [ ] Documentation
- [ ] Format code

¹. https://www.youtube.com/watch?v=dTd499Y31ig
². https://github.com/DavHau/pkgs-modules/issues/1
³. https://discourse.nixos.org/t/nixpkgs-nixos-is-an-expert-system-database/671/7
---
 lib/default.nix                      |   1 +
 lib/simple-options.nix               |  89 ++++++++++++++++
 lib/tests/modules/simple-options.nix | 146 +++++++++++++++++++++++++++
 3 files changed, 236 insertions(+)
 create mode 100644 lib/simple-options.nix
 create mode 100644 lib/tests/modules/simple-options.nix

diff --git a/lib/default.nix b/lib/default.nix
index 8fea4b8ad637..ce49f1dec089 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -32,6 +32,7 @@ let
     # module system
     modules = callLibs ./modules.nix;
     options = callLibs ./options.nix;
+    simple-options = callLibs ./simple-options.nix;
     types = callLibs ./types.nix;
 
     # constants
diff --git a/lib/simple-options.nix b/lib/simple-options.nix
new file mode 100644
index 000000000000..0f6bb60ba4d8
--- /dev/null
+++ b/lib/simple-options.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  attrAttr ? "attrsOf",
+  listAttr ? "listOf",
+  subMAttr ? "options",
+  typeAttr ? "type",
+  debug    ? false,
+  ...
+}:
+module:
+let
+  mkOptionW = breadcrumb: optName: optDef:
+    let result = lib.mkOption (toOption breadcrumb optName optDef);
+    in
+      if debug then
+        builtins.trace ''
+          function: modulazy.mkOptionWrapper
+          args:
+            breadcrumb: ${builtins.concatStringsSep "." breadcrumb}
+            optName: ${optName}
+            optDef: ${builtins.concatStringsSep " " (builtins.attrNames optDef)}
+          result: ${builtins.concatStringsSep " " (builtins.attrNames result)}
+        ''
+        result
+      else result;
+
+  toOptions = breadcrumb: options: { options = builtins.mapAttrs (mkOptionW breadcrumb) options; };
+
+  toType    = breadcrumb: type:
+    let result =
+      if builtins.typeOf breadcrumb != "list"
+        then builtins.throw ''breadcrumb must be a list, instead it is a ${builtins.typeOf breadcrumb}'' else
+      if builtins.typeOf type       != "set"
+        then builtins.throw ''type must be a attrset, instead it is a ${builtins.typeOf type}, breadcrumb: ${builtins.concatStringsSep "." breadcrumb}'' else
+      if builtins.hasAttr "_type" type
+        then type else
+      if builtins.hasAttr typeAttr type
+        then toType type.type else
+      if builtins.hasAttr attrAttr type
+        then lib.types.attrsOf   (toType    (breadcrumb ++ [attrAttr]) type."${attrAttr}") else
+      if builtins.hasAttr listAttr type
+        then lib.types.listOf    (toType    (breadcrumb ++ [listAttr]) type."${listAttr}") else
+      if builtins.hasAttr subMAttr type
+        then lib.types.submodule (toOptions (breadcrumb ++ [subMAttr]) type."${subMAttr}")
+      else
+        builtins.throw ''${builtins.concatStringsSep "." breadcrumb} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
+    in
+      if debug then
+        builtins.trace ''
+          function: modulazy.toType
+          args:
+            breadcrumb: ${builtins.concatStringsSep "." breadcrumb}
+            type: ${builtins.concatStringsSep " " (builtins.attrNames type)}
+          result: ${builtins.concatStringsSep " " (builtins.attrNames result)}
+        ''
+        result
+      else result;
+
+  toOption  = breadcrumb: optName: optDef:
+    let result =
+      if builtins.typeOf breadcrumb != "list"
+        then builtins.throw ''breadcrumb must be a list, instead it is a ${builtins.typeOf breadcrumb}'' else
+      if builtins.typeOf optName    != "string"
+        then builtins.throw ''optName must be a string, instead it is a ${builtins.typeOf optName}, breadcrumb: ${builtins.concatStringsSep "." breadcrumb}'' else
+      if builtins.typeOf optDef     != "set"
+        then builtins.throw ''optDef must be a attrset, instead it is a ${builtins.typeOf optDef}, breadcrumb: ${builtins.concatStringsSep "." breadcrumb}, optName: ${optName}'' else
+      if builtins.hasAttr typeAttr optDef
+        then optDef else
+      if builtins.hasAttr attrAttr optDef
+        then builtins.removeAttrs optDef [attrAttr] // { type = lib.types.attrsOf   (toType    (breadcrumb ++ [optName attrAttr]) optDef."${attrAttr}");} else
+      if builtins.hasAttr listAttr optDef
+        then builtins.removeAttrs optDef [listAttr] // { type = lib.types.listOf    (toType    (breadcrumb ++ [optName listAttr]) optDef."${listAttr}");} else
+      if builtins.hasAttr subMAttr optDef
+        then builtins.removeAttrs optDef [subMAttr] // { type = lib.types.submodule (toOptions (breadcrumb ++ [optName subMAttr]) optDef."${subMAttr}");}
+      else
+        builtins.throw ''${builtins.concatStringsSep "." (breadcrumb ++ optName)} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
+    in
+      if debug then
+        builtins.trace ''
+          function: modulazy.toOption
+          args:
+            breadcrumb: ${builtins.concatStringsSep "." breadcrumb}
+            optName: ${optName}
+            optDef: ${builtins.concatStringsSep " " (builtins.attrNames optDef)}
+          result: ${builtins.concatStringsSep " " (builtins.attrNames result)}
+        ''
+        result
+      else result;
+in  module // toOptions [subMAttr] module."${subMAttr}"
diff --git a/lib/tests/modules/simple-options.nix b/lib/tests/modules/simple-options.nix
new file mode 100644
index 000000000000..934610be7529
--- /dev/null
+++ b/lib/tests/modules/simple-options.nix
@@ -0,0 +1,146 @@
+# Test Cases
+
+# options.TYPe.type = {_type }
+
+# options.ATTrsOf.attrsOf =   { type } | { listOf } | { attrsOf } | { options }
+# options.LiSTOf.listOf   =   { type } | { listOf } | { attrsOf } | { options }
+# options.OPTions.options = { OPTions =
+#                             { type } | { listOf } | { attrsOf } | { options } }
+
+# options.ATTrsOf -> ATTrsOf -> TYPe
+# options.ATTrsOf -> LIStOf  -> TYPe
+# options.ATTrsOf -> OPTions -> TYPe
+
+# options.LIStOf  -> ATTrsOf -> TYPe
+# options.LIStOf  -> LIStOf  -> TYPe
+# options.LIStOf  -> OPTions -> TYPe
+
+# options.OPTions -> ATTrsOf -> TYPe
+# options.OPTions -> LIStOf  -> TYPe
+# options.OPTions -> OPTions -> TYPe
+
+# nix eval --show-trace --impure --expr '(import ./simple-options.nix { lib = (import <nixpkgs> {}).lib; })'|sed 's/.repeated./<repeated>/g'|nix run nixpkgs#alejandra
+# alejandra isn't required but provide some nice output
+
+
+{ lib, ... }:
+lib.simpleOptions {
+  # Basic cases
+
+  options.ATT.attrsOf     = lib.types.str;
+  options.ATT.default     = {};
+  options.ATT.description = "attrset of strings";
+  options.ATT.example     = {};
+
+  options.LST.default     = [];
+  options.LST.description = "list of string";
+  options.LST.example     = [];
+  options.LST.listOf      = lib.types.str;
+
+  options.TYP.default     = "";
+  options.TYP.description = "string option example";
+  options.TYP.example     = "some string";
+  options.TYP.type        = lib.types.str;
+
+  # Nested attrs
+
+  options.ATT-ATT.default      = {};
+  options.ATT-ATT.description  = "attrset of attrset";
+  options.ATT-ATT.example      = {};
+
+  options.ATT-LST.default      = {};
+  options.ATT-LST.description  = "attrset of lists";
+  options.ATT-LST.example      = {};
+
+  options.ATT-ATT.attrsOf.default      = {};
+  options.ATT-ATT.attrsOf.description  = "attrset of strings";
+  options.ATT-ATT.attrsOf.example      = {};
+  options.ATT-ATT.attrsOf.attrsOf      = lib.types.str;
+
+  options.ATT-LST.attrsOf.default      = {};
+  options.ATT-LST.attrsOf.description  = "list of strings";
+  options.ATT-LST.attrsOf.example      = {};
+  options.ATT-LST.attrsOf.listOf       = lib.types.str;
+
+  options.ATT-OPT.attrsOf.default      = {};
+  options.ATT-OPT.attrsOf.description  = "options with one attr";
+  options.ATT-OPT.attrsOf.example      = {};
+
+  options.ATT-OPT.attrsOf.options.ATT-OPT-TYP.default     = "";
+  options.ATT-OPT.attrsOf.options.ATT-OPT-TYP.description = "option of options of attrset";
+  options.ATT-OPT.attrsOf.options.ATT-OPT-TYP.type        = lib.types.str;
+  options.ATT-OPT.attrsOf.options.ATT-OPT-TYP.example     = "";
+
+  # Nested lists
+
+  options.LST-ATT.default       = [];
+  options.LST-ATT.description   = "list of attrset";
+  options.LST-ATT.example       = [];
+
+  options.LST-ATT.listOf.default      = [];
+  options.LST-ATT.listOf.description  = "attrset of strings";
+  options.LST-ATT.listOf.example      = [];
+  options.LST-ATT.listOf.attrsOf      = lib.types.str;
+
+  options.LST-LST.default       = {};
+  options.LST-LST.description   = "list of lists";
+  options.LST-LST.example       = {};
+
+  options.LST-LST.listOf.default      = {};
+  options.LST-LST.listOf.description  = "list of strings";
+  options.LST-LST.listOf.example      = {};
+  options.LST-LST.listOf.listOf       = lib.types.str;
+
+  options.LST-OPT.default       = {};
+  options.LST-OPT.description   = "list of options";
+  options.LST-OPT.example       = {};
+
+  options.LST-OPT.listOf.default      = {};
+  options.LST-OPT.listOf.description  = "options with one attr";
+  options.LST-OPT.listOf.example      = {};
+
+  options.LST-OPT.listOf.options.LST-OPT-TYP.default     = "";
+  options.LST-OPT.listOf.options.LST-OPT-TYP.description = "option of options of lists";
+  options.LST-OPT.listOf.options.LST-OPT-TYP.type        = lib.types.str;
+  options.LST-OPT.listOf.options.LST-OPT-TYP.example     = "";
+
+  # Nested options
+
+  options.OPT.default     = {};
+  options.OPT.example     = {};
+  options.OPT.description = "options holder";
+
+  options.OPT.options.OPT-TYP.default     = "";
+  options.OPT.options.OPT-TYP.description = "second level str";
+  options.OPT.options.OPT-TYP.type        = lib.types.str;
+  options.OPT.options.OPT-TYP.example     = "some string";
+
+  options.OPT.options.OPT-ATT.default     = {};
+  options.OPT.options.OPT-ATT.description = "second level attrset of strings";
+  options.OPT.options.OPT-ATT.attrsOf     = lib.types.str;
+  options.OPT.options.OPT-ATT.example     = {};
+
+  options.OPT.options.OPT-LST.default     = [];
+  options.OPT.options.OPT-LST.description = "second level list of strings";
+  options.OPT.options.OPT-LST.listOf      = lib.types.str;
+  options.OPT.options.OPT-LST.example     = [];
+
+  options.OPT.options.OPT-OPT.default     = {};
+  options.OPT.options.OPT-OPT.example     = {};
+  options.OPT.options.OPT-OPT.description = "second level options holder";
+
+  options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.default     = "";
+  options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.description = "third level str";
+  options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.type        = lib.types.str;
+  options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.example     = "some string";
+
+  options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.default     = {};
+  options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.description = "Third level hasmap of strings str";
+  options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.attrsOf     = lib.types.str;
+  options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.example     = {};
+
+  options.OPT.options.OPT-OPT.options.OPT-OPT-LST.default     = [];
+  options.OPT.options.OPT-OPT.options.OPT-OPT-LST.description = "Third level list of strings str";
+  options.OPT.options.OPT-OPT.options.OPT-OPT-LST.listOf      = lib.types.str;
+  options.OPT.options.OPT-OPT.options.OPT-OPT-LST.example     = [];
+}
