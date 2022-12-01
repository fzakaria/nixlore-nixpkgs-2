From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] module system: internalise prefix-stripping logic
Date: Thu, 01 Dec 2022 20:43:19 +0000
Message-ID: <203994.patch.b3ab3a42a109@nixpkgs.nixlore.dev>
In-Reply-To: <203994@nixpkgs.nixlore.dev>
References: <203994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203994/commits/b3ab3a42a1096648d46b5910779538b4d310fc1a
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an internal `_module.sources` option which specifies a list of
sources to be used by `lib.strings.lookupPrefix` to render paths in
option values and declarations.
The sources always include the `nixpkgsSource`, which links to the
manual for `lib.trivial.manualRevision`.

Implement this logic in a new `lib.optionsToDocTemplate` function which
deprecates `lib.optionAttrSetToDocList`. The returned option
declarations are now attrsets as returned by `lookupPrefix`.
If `decl.source` is set, then the declaration is rendered using angle
bracket syntax: `<${decl.source}/${decl.path}>`. Other consumers are
free to treat the source name as they intend.

Deprecate `documentation.nixos.extraModuleSources`, converting it to
`_module.sources` with `name` set to `_unknown`.

We now call `eval-cacheable-options.nix` with a single filtered nixpkgs
source, which is easier to maintain than a bunch of paths and allows
things to work more smoothly (mainly `lib.trivial.release` can access
../.version, and `lib.nixpkgsSource` works as intended so we don't
need to special-case anything).
---
 doc/doc-support/default.nix                   |  12 ---
 lib/default.nix                               |   2 +-
 lib/modules.nix                               |  44 ++++++--
 lib/options.nix                               | 101 ++++++++++--------
 lib/tests/misc.nix                            |   2 +-
 nixos/doc/manual/default.nix                  |  36 +------
 nixos/lib/eval-cacheable-options.nix          |  36 ++-----
 nixos/lib/make-options-doc/default.nix        |  20 ++--
 nixos/lib/make-options-doc/mergeJSON.py       |   6 --
 .../make-options-doc/options-to-docbook.xsl   |  57 +++-------
 nixos/modules/misc/documentation.nix          |  56 ++++------
 nixos/modules/services/matrix/synapse.nix     |   1 -
 12 files changed, 158 insertions(+), 215 deletions(-)

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index b52e3e9e355d..46c72cc6aef6 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -32,18 +32,6 @@ let
   optionsDoc = pkgs.nixosOptionsDoc {
     inherit (pkgs.lib.evalModules { modules = [ ../../pkgs/top-level/config.nix ]; }) options;
     documentType = "none";
-    transformOptions = opt:
-      opt // {
-        declarations =
-          map
-            (decl:
-              if hasPrefix (toString ../..) (toString decl)
-              then
-                let subpath = removePrefix "/" (removePrefix (toString ../..) (toString decl));
-                in { url = "https://github.com/NixOS/nixpkgs/blob/master/${subpath}"; name = subpath; }
-              else decl)
-            opt.declarations;
-        };
   };
 
 in pkgs.runCommand "doc-support" {}
diff --git a/lib/default.nix b/lib/default.nix
index c567873aa0f5..cfb92a2fc6bf 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -131,7 +131,7 @@ let
     inherit (self.options) isOption mkEnableOption mkSinkUndeclaredOptions
       mergeDefaultOption mergeOneOption mergeEqualOption mergeUniqueOption
       getValues getFiles
-      optionAttrSetToDocList optionAttrSetToDocList'
+      optionAttrSetToDocList optionsToDocTemplate
       scrubOptionValue literalExpression literalExample literalDocBook
       showOption showOptionWithDefLocs showFiles
       unknownModule mkOption mkPackageOption
diff --git a/lib/modules.nix b/lib/modules.nix
index 204a2cc1ac12..deaebefef8eb 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -137,10 +137,10 @@ rec {
       # When extended with extendModules or moduleType, a fresh instance of
       # this module is used, to avoid conflicts and allow chaining of
       # extendModules.
-      internalModule = rec {
-        _file = "lib/modules.nix";
+      internalModule = {
+        _file = ./modules.nix;
 
-        key = _file;
+        key = "lib/modules.nix";
 
         options = {
           _module.args = mkOption {
@@ -238,6 +238,32 @@ rec {
               within a configuration, but can be used in module imports.
             '';
           };
+
+          _module.sources = mkOption {
+            type = with types; let
+              # Using a submodule here results in infinite recursion, unsurprisingly
+              sourceType = mkOptionType {
+                name = "source";
+                description = "module source accepted by lib.strings.lookupPrefix";
+                descriptionClass = "composite";
+                check = source: isAttrs source
+                  && source ? root && path.check source.root
+                  && source ? name && str.check source.name
+                  && (source ? mkUrl -> isFunction source.mkUrl);
+                merge = lib.options.mergeOneOption;
+              };
+            in listOf sourceType;
+            default = [ ];
+            internal = true;
+            description = lib.mdDoc ''
+              A list of module sources, in the format accepted by `lib.strings.lookupPrefix`.
+              These are used by `lib.optionsToDocTemplate` for rendering store paths as URLs in documentation.
+            '';
+            example = lib.literalExpression ''
+              # e.g. with options from modules in ''${pkgs.foo}/nix:
+              [ { name = "foo"; root = pkgs.foo; mkUrl = m: "https://example.com/foo/" + m; ]
+            '';
+          };
         };
 
         config = {
@@ -246,6 +272,7 @@ rec {
             moduleType = type;
           };
           _module.specialArgs = specialArgs;
+          _module.sources = mkAfter [ lib.nixpkgsSource ];
         };
       };
 
@@ -646,7 +673,7 @@ rec {
      'loc' is the list of attribute names where the option is located.
 
      'opts' is a list of modules.  Each module has an options attribute which
-     correspond to the definition of 'loc' in 'opt.file'. */
+     correspond to the definition of 'loc' in 'opt._file'. */
   mergeOptionDecls =
    loc: opts:
     foldl' (res: opt:
@@ -673,7 +700,12 @@ rec {
             if getSubModules != null then map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
             else res.options;
         in opt.options // res //
-          { declarations = res.declarations ++ [opt._file];
+          { declarations =
+              # Ensure the "main" declaration (the one with the default if there's one,
+              # description otherwise) ends up first in the list.
+              if opt.options ? default || (! (res ? default) && opt.options ? description)
+              then [opt._file] ++ res.declarations
+              else res.declarations ++ [opt._file];
             options = submodules;
           } // typeSet
     ) { inherit loc; declarations = []; options = []; } opts;
@@ -901,7 +933,7 @@ rec {
   mkBefore = mkOrder 500;
   mkAfter = mkOrder 1500;
 
-  # The default priority for things that don't have a priority specified.
+  # The default override priority for things that don't have a priority specified.
   defaultPriority = 100;
 
   # Convenient property used to transfer all definitions and their
diff --git a/lib/options.nix b/lib/options.nix
index b13687576e81..327102c1470a 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -214,38 +214,64 @@ rec {
   */
   getFiles = map (x: x.file);
 
-  # Generate documentation template from the list of option declaration like
-  # the set generated with filterOptionSets.
-  optionAttrSetToDocList = optionAttrSetToDocList' [];
+  /* Generates a flat list of options suitable for documentation generation from
+     an `options` attrset produced by `evalModules`.
 
-  optionAttrSetToDocList' = _: options:
-    concatMap (opt:
-      let
-        docOption = rec {
-          loc = opt.loc;
-          name = showOption opt.loc;
-          description = opt.description or null;
-          declarations = filter (x: x != unknownModule) opt.declarations;
-          internal = opt.internal or false;
-          visible =
-            if (opt?visible && opt.visible == "shallow")
-            then true
-            else opt.visible or true;
-          readOnly = opt.readOnly or false;
-          type = opt.type.description or "unspecified";
-        }
-        // optionalAttrs (opt ? example) { example = renderOptionValue opt.example; }
-        // optionalAttrs (opt ? default) { default = renderOptionValue (opt.defaultText or opt.default); }
-        // optionalAttrs (opt ? relatedPackages && opt.relatedPackages != null) { inherit (opt) relatedPackages; };
-
-        subOptions =
-          let ss = opt.type.getSubOptions opt.loc;
-          in if ss != {} then optionAttrSetToDocList' opt.loc ss else [];
-        subOptionsVisible = docOption.visible && opt.visible or null != "shallow";
-      in
-        # To find infinite recursion in NixOS option docs:
-        # builtins.trace opt.loc
-        [ docOption ] ++ optionals subOptionsVisible subOptions) (collect isOption options);
+     The returned options obey the following specification:
+
+     - `type` is a string
+     - `default` and `example` are {_type, text} attrsets as returned by
+       `literalExpression`, `literalMD`, etc.
+     - `declarations` is a list of {path, source?, url?} attrsets as returned by
+       `lib.strings.lookupPrefix`
+  */
+  optionsToDocTemplate =
+    { options
+    # Additional transformation to apply to each option.
+    , transformOptions ? lib.id
+    }: let
+      moduleSources = options._module.sources.value or [];
+      mkDeclaration = lib.strings.lookupPrefix moduleSources;
+      renderOptionValue = v:
+        if v ? _type && v ? text then v
+        else literalExpression (lib.generators.toPretty {
+          multiline = true;
+          allowPrettyValues = true;
+          searchPath = moduleSources;
+        } v);
+      go = opts:
+        lib.flip concatMap (collect isOption opts) (opt: let
+          docOption = rec {
+            loc = opt.loc;
+            name = showOption opt.loc;
+            description = opt.description or null;
+            declarations = map mkDeclaration (filter (x: x != unknownModule) opt.declarations);
+            internal = opt.internal or false;
+            visible =
+              (opt?visible && opt.visible == "shallow")
+              || opt.visible or true;
+            readOnly = opt.readOnly or false;
+            type = opt.type.description or "unspecified";
+          }
+          // optionalAttrs (opt ? example) { example = renderOptionValue opt.example; }
+          // optionalAttrs (opt ? default) { default = renderOptionValue (opt.defaultText or opt.default); }
+          // optionalAttrs (opt ? relatedPackages && opt.relatedPackages != null) { inherit (opt) relatedPackages; };
+
+          subOptions =
+            let ss = opt.type.getSubOptions opt.loc;
+            in if ss != {} then go ss else [];
+          subOptionsVisible = docOption.visible && opt.visible or null != "shallow";
+        in
+          # To find infinite recursion in NixOS option docs:
+          # builtins.trace opt.loc
+          [ (transformOptions docOption) ] ++ optionals subOptionsVisible subOptions);
+    in go options;
+
+  /* For backwards compatibility. */
+  optionAttrSetToDocList = options: optionsToDocTemplate {
+    inherit options;
+    transformOptions = opt: opt // { declarations = map (d: d.path) opt.declarations; };
+  };
 
 
   /* This function recursively removes all derivation attributes from
@@ -256,7 +282,7 @@ rec {
      (on the order of megabytes) and is not actually used by the
      manual generator.
 
-     This function was made obsolete by renderOptionValue and is kept for
+     This function was made obsolete by optionsToDocTemplate and is kept for
      compatibility with out-of-tree code.
   */
   scrubOptionValue = x:
@@ -267,17 +293,6 @@ rec {
     else x;
 
 
-  /* Ensures that the given option value (default or example) is a `_type`d string
-     by rendering Nix values to `literalExpression`s.
-  */
-  renderOptionValue = v:
-    if v ? _type && v ? text then v
-    else literalExpression (lib.generators.toPretty {
-      multiline = true;
-      allowPrettyValues = true;
-    } v);
-
-
   /* For use in the `defaultText` and `example` option attributes. Causes the
      given string to be rendered verbatim in the documentation as Nix code. This
      is necessary for complex values, e.g. functions, or values that depend on
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 3ee911c22730..7485657b2b17 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -948,7 +948,7 @@ runTests {
           modules = [ module ];
         }).options;
 
-        locs = filter (o: ! o.internal) (optionAttrSetToDocList options);
+        locs = filter (o: ! o.internal) (optionsToDocTemplate { inherit options; });
       in map (o: o.loc) locs;
     expected = [ [ "_module" "args" ] [ "foo" ] [ "foo" "<name>" "bar" ] [ "foo" "bar" ] ];
   };
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 6db20cdd6418..176e6553faef 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -1,41 +1,24 @@
 { pkgs
 , options
 , config
-, version
-, revision
-, extraSources ? []
 , baseOptionsJSON ? null
 , warningsAreErrors ? true
 , allowDocBook ? true
-, prefix ? ../../..
 }:
 
 with pkgs;
 
 let
-  inherit (lib) hasPrefix removePrefix;
-
   lib = pkgs.lib;
 
+  version = lib.trivial.release;
+
   docbook_xsl_ns = pkgs.docbook-xsl-ns.override {
     withManOptDedupPatch = true;
   };
 
-  # We need to strip references to /nix/store/* from options,
-  # including any `extraSources` if some modules came from elsewhere,
-  # or else the build will fail.
-  #
-  # E.g. if some `options` came from modules in ${pkgs.customModules}/nix,
-  # you'd need to include `extraSources = [ pkgs.customModules ]`
-  prefixesToStrip = map (p: "${toString p}/") ([ prefix ] ++ extraSources);
-  stripAnyPrefixes = lib.flip (lib.foldr lib.removePrefix) prefixesToStrip;
-
   optionsDoc = buildPackages.nixosOptionsDoc {
-    inherit options revision baseOptionsJSON warningsAreErrors allowDocBook;
-    transformOptions = opt: opt // {
-      # Clean up declaration sites to not refer to the NixOS source tree.
-      declarations = map stripAnyPrefixes opt.declarations;
-    };
+    inherit options baseOptionsJSON warningsAreErrors allowDocBook;
   };
 
   nixos-lib = import ../../lib { };
@@ -48,19 +31,6 @@ let
       };
     in buildPackages.nixosOptionsDoc {
       inherit (eval) options;
-      inherit (revision);
-      transformOptions = opt: opt // {
-        # Clean up declaration sites to not refer to the NixOS source tree.
-        declarations =
-          map
-            (decl:
-              if hasPrefix (toString ../../..) (toString decl)
-              then
-                let subpath = removePrefix "/" (removePrefix (toString ../../..) (toString decl));
-                in { url = "https://github.com/NixOS/nixpkgs/blob/master/${subpath}"; name = subpath; }
-              else decl)
-            opt.declarations;
-      };
       documentType = "none";
       variablelistId = "test-options-list";
       optionIdPrefix = "test-opt-";
diff --git a/nixos/lib/eval-cacheable-options.nix b/nixos/lib/eval-cacheable-options.nix
index c3ba2ce66375..322f862573ed 100644
--- a/nixos/lib/eval-cacheable-options.nix
+++ b/nixos/lib/eval-cacheable-options.nix
@@ -1,23 +1,18 @@
-{ libPath
-, pkgsLibPath
-, nixosPath
-, modules
+{ modules
 , stateVersion
-, release
 }:
 
 let
-  lib = import libPath;
-  modulesPath = "${nixosPath}/modules";
+  lib = import <nixpkgs/lib>;
   # dummy pkgs set that contains no packages, only `pkgs.lib` from the full set.
   # not having `pkgs.lib` causes all users of `pkgs.formats` to fail.
-  pkgs = import pkgsLibPath {
+  pkgs = import <nixpkgs/pkgs/pkgs-lib> {
     inherit lib;
-    pkgs = null;
+    pkgs = throw "pkgs-lib tried to use pkgs for cacheable options build";
   };
-  utils = import "${nixosPath}/lib/utils.nix" {
+  utils = import <nixpkgs/nixos/lib/utils.nix> {
     inherit config lib;
-    pkgs = null;
+    pkgs = throw "utils.nix tried to use pkgs for cacheable options build";
   };
   # this is used both as a module and as specialArgs.
   # as a module it sets the _module special values, as specialArgs it makes `config`
@@ -28,26 +23,17 @@ let
     system.stateVersion = stateVersion;
   };
   eval = lib.evalModules {
-    modules = (map (m: "${modulesPath}/${m}") modules) ++ [
+    modules = (map (m: <nixpkgs/nixos/modules> + "/${m}") modules) ++ [
       config
     ];
     specialArgs = {
       inherit config pkgs utils;
     };
   };
-  docs = import "${nixosPath}/doc/manual" {
-    pkgs = pkgs // {
-      inherit lib;
-      # duplicate of the declaration in all-packages.nix
-      buildPackages.nixosOptionsDoc = attrs:
-        (import "${nixosPath}/lib/make-options-doc")
-          ({ inherit pkgs lib; } // attrs);
-    };
-    config = config.config;
-    options = eval.options;
-    version = release;
-    revision = "release-${release}";
-    prefix = modulesPath;
+  docs = import <nixpkgs/nixos/lib/make-options-doc> {
+    inherit lib;
+    pkgs = throw "make-options-doc tried to use pkgs for cacheable options build";
+    inherit (eval) options;
   };
 in
   docs.optionsNix
diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 6c2578fcd522..b7a7b6b57cf8 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -18,17 +18,19 @@
 */
 { pkgs
 , lib
+
+# Passed to lib.optionsToDocTemplate
 , options
-, transformOptions ? lib.id  # function for additional tranformations of the options
+, transformOptions ? lib.id
+
 , documentType ? "appendix" # TODO deprecate "appendix" in favor of "none"
                             #      and/or rename function to moduleOptionDoc for clean slate
 
-  # If you include more than one option list into a document, you need to
-  # provide different ids.
+# If you include more than one option list into a document, you need to
+# provide different ids.
 , variablelistId ? "configuration-variable-list"
-  # String to prefix to the option XML/HTML id attributes.
+# String to prefix to the option XML/HTML id attributes.
 , optionIdPrefix ? "opt-"
-, revision ? "" # Specify revision for the options
 # a set of options the docs we are generating will be merged into, as if by recursiveUpdate.
 # used to split the options doc build into a static part (nixos/modules) and a dynamic part
 # (non-nixos modules imported via configuration.nix, other module sources).
@@ -45,9 +47,10 @@
 }:
 
 let
-  rawOpts = lib.optionAttrSetToDocList options;
-  transformedOpts = map transformOptions rawOpts;
-  filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;
+  rawOpts = lib.optionsToDocTemplate {
+    inherit options transformOptions;
+  };
+  filteredOpts = lib.filter (opt: opt.visible && !opt.internal) rawOpts;
   optionsList = lib.flip map filteredOpts
    (opt: opt
     // lib.optionalAttrs (opt ? relatedPackages && opt.relatedPackages != []) { relatedPackages = genRelatedPackages opt.relatedPackages opt.name; }
@@ -173,7 +176,6 @@ in rec {
     ${pkgs.python3Minimal}/bin/python ${./sortXML.py} $optionsXML sorted.xml
     ${pkgs.libxslt.bin}/bin/xsltproc \
       --stringparam documentType '${documentType}' \
-      --stringparam revision '${revision}' \
       --stringparam variablelistId '${variablelistId}' \
       --stringparam optionIdPrefix '${optionIdPrefix}' \
       -o intermediate.xml ${./options-to-docbook.xsl} sorted.xml
diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
index 750cd24fc653..8aaf39d4e7cd 100644
--- a/nixos/lib/make-options-doc/mergeJSON.py
+++ b/nixos/lib/make-options-doc/mergeJSON.py
@@ -237,12 +237,6 @@ for arg in sys.argv[1:]:
 options = pivot(json.load(open(sys.argv[1 + optOffset], 'r')))
 overrides = pivot(json.load(open(sys.argv[2 + optOffset], 'r')))
 
-# fix up declaration paths in lazy options, since we don't eval them from a full nixpkgs dir
-for (k, v) in options.items():
-    # The _module options are not declared in nixos/modules
-    if v.value['loc'][0] != "_module":
-        v.value['declarations'] = list(map(lambda s: f'nixos/modules/{s}' if isinstance(s, str) else s, v.value['declarations']))
-
 # merge both descriptions
 for (k, v) in overrides.items():
     cur = options.setdefault(k, v).value
diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
index 0fe14a6d2d16..24eb4357e3ef 100644
--- a/nixos/lib/make-options-doc/options-to-docbook.xsl
+++ b/nixos/lib/make-options-doc/options-to-docbook.xsl
@@ -11,9 +11,7 @@
 
   <xsl:output method='xml' encoding="UTF-8" />
 
-  <xsl:param name="revision" />
   <xsl:param name="documentType" />
-  <xsl:param name="program" />
   <xsl:param name="variablelistId" />
   <xsl:param name="optionIdPrefix" />
 
@@ -218,56 +216,29 @@
     <simplelist>
       <!--
         Example:
-          opt.declarations = [ { name = "foo/bar.nix"; url = "https://github.com/....."; } ];
+          opt.declarations = [
+            { source = "nixpkgs"; path = "foo/bar.nix"; url = ...; } # <nixpkgs/foo/bar.nix>
+            { path = "/foo/bar.nix"; }                               # links to file:///foo/bar.nix
+            { path = "foo/bar.nix"; }                                # no link
+          ];
       -->
-      <xsl:for-each select="list/attrs[attr[@name = 'name']]">
+      <xsl:for-each select="list/attrs[attr[@name = 'path']]">
         <member><filename>
-          <xsl:if test="attr[@name = 'url']">
-            <xsl:attribute name="xlink:href"><xsl:value-of select="attr[@name = 'url']/string/@value"/></xsl:attribute>
-          </xsl:if>
-          <xsl:value-of select="attr[@name = 'name']/string/@value"/>
-        </filename></member>
-      </xsl:for-each>
-
-      <!--
-        When the declarations/definitions are raw strings,
-        fall back to hardcoded location logic, specific to Nixpkgs.
-      -->
-      <xsl:for-each select="list/string">
-        <member><filename>
-          <!-- Hyperlink the filename either to the NixOS Subversion
-          repository (if it’s a module and we have a revision number),
-          or to the local filesystem. -->
           <xsl:choose>
-            <xsl:when test="not(starts-with(@value, '/'))">
-              <xsl:choose>
-                <xsl:when test="$revision = 'local'">
-                  <xsl:attribute name="xlink:href">https://github.com/NixOS/nixpkgs/blob/master/<xsl:value-of select="@value"/></xsl:attribute>
-                </xsl:when>
-                <xsl:otherwise>
-                  <xsl:attribute name="xlink:href">https://github.com/NixOS/nixpkgs/blob/<xsl:value-of select="$revision"/>/<xsl:value-of select="@value"/></xsl:attribute>
-                </xsl:otherwise>
-              </xsl:choose>
+            <xsl:when test="attr[@name = 'url']">
+              <xsl:attribute name="xlink:href"><xsl:value-of select="attr[@name = 'url']/string/@value"/></xsl:attribute>
             </xsl:when>
-            <xsl:when test="$revision != 'local' and $program = 'nixops' and contains(@value, '/nix/')">
-              <xsl:attribute name="xlink:href">https://github.com/NixOS/nixops/blob/<xsl:value-of select="$revision"/>/nix/<xsl:value-of select="substring-after(@value, '/nix/')"/></xsl:attribute>
+            <xsl:when test="attr[@name = 'source']"></xsl:when>
+            <xsl:when test="starts-with(attr[@name = 'path']/string/@value, '/')">
+              <xsl:attribute name="xlink:href">file://<xsl:value-of select="str:encode-uri(attr[@name = 'path']/string/@value, false())" /></xsl:attribute>
             </xsl:when>
-            <xsl:otherwise>
-              <xsl:attribute name="xlink:href">file://<xsl:value-of select="@value"/></xsl:attribute>
-            </xsl:otherwise>
           </xsl:choose>
-          <!-- Print the filename and make it user-friendly by replacing the
-          /nix/store/<hash> prefix by the default location of nixos
-          sources. -->
           <xsl:choose>
-            <xsl:when test="not(starts-with(@value, '/'))">
-              &lt;nixpkgs/<xsl:value-of select="@value"/>&gt;
-            </xsl:when>
-            <xsl:when test="contains(@value, 'nixops') and contains(@value, '/nix/')">
-              &lt;nixops/<xsl:value-of select="substring-after(@value, '/nix/')"/>&gt;
+            <xsl:when test="attr[@name = 'source']">
+              &lt;<xsl:value-of select="attr[@name = 'source']/string/@value"/>/<xsl:value-of select="attr[@name = 'path']/string/@value"/>&gt;
             </xsl:when>
             <xsl:otherwise>
-              <xsl:value-of select="@value" />
+              <xsl:value-of select="attr[@name = 'path']/string/@value"/>
             </xsl:otherwise>
           </xsl:choose>
         </filename></member>
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index 64a8f7846b46..b17be96ed180 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -14,6 +14,7 @@ let
     in
       cfg.nixos.options.splitBuild
         && builtins.isPath m
+        && hasPrefix "${modulesPath}/" (toString m)
         && isFunction f
         && instance ? options
         && instance.meta.buildDocsInSandbox or true;
@@ -29,9 +30,6 @@ let
 
   manual = import ../../doc/manual rec {
     inherit pkgs config;
-    version = config.system.nixos.release;
-    revision = "release-${version}";
-    extraSources = cfg.nixos.extraModuleSources;
     options =
       let
         scrubbedEval = evalModules {
@@ -63,19 +61,18 @@ let
       in scrubbedEval.options;
 
     baseOptionsJSON =
-      let
-        filter =
-          builtins.filterSource
-            (n: t:
-              cleanSourceFilter n t
-              && (t == "directory" -> baseNameOf n != "tests")
-              && (t == "file" -> hasSuffix ".nix" n)
-            );
-      in
         pkgs.runCommand "lazy-options.json" {
-          libPath = filter (pkgs.path + "/lib");
-          pkgsLibPath = filter (pkgs.path + "/pkgs/pkgs-lib");
-          nixosPath = filter (pkgs.path + "/nixos");
+          filteredNixpkgs = builtins.path {
+            name = "filtered-nixpkgs";
+            path = pkgs.path;
+            filter = let dirs = [ "lib/" "pkgs/pkgs-lib/" "nixos/" ]; in
+              path: type: let p = lib.removePrefix (toString pkgs.path + "/") (toString path); in
+              cleanSourceFilter path type && (
+                if type == "directory" then
+                  baseNameOf path != "tests" && p != "nixos/doc" && lib.any (dir: lib.hasPrefix dir (p + "/") || lib.hasPrefix (p + "/") dir) dirs
+                else
+                  p == ".version" || lib.any (dir: lib.hasPrefix dir p) dirs);
+          };
           modules = map (p: ''"${removePrefix "${modulesPath}/" (toString p)}"'') docModules.lazy;
         } ''
           export NIX_STORE_DIR=$TMPDIR/store
@@ -83,15 +80,12 @@ let
           ${pkgs.buildPackages.nix}/bin/nix-instantiate \
             --show-trace \
             --eval --json --strict \
-            --argstr libPath "$libPath" \
-            --argstr pkgsLibPath "$pkgsLibPath" \
-            --argstr nixosPath "$nixosPath" \
+            -I nixpkgs="$filteredNixpkgs" \
             --arg modules "[ $modules ]" \
             --argstr stateVersion "${options.system.stateVersion.default}" \
-            --argstr release "${config.system.nixos.release}" \
-            $nixosPath/lib/eval-cacheable-options.nix > $out \
+            '<nixpkgs/nixos/lib/eval-cacheable-options.nix>' > $out \
             || {
-              echo -en "\e[1;31m"
+              printf '\e[1;31m'
               echo 'Cacheable portion of option doc build failed.'
               echo 'Usually this means that an option attribute that ends up in documentation (eg' \
                 '`default` or `description`) depends on the restricted module arguments' \
@@ -101,7 +95,7 @@ let
                 'location. Remove the references to restricted arguments (eg by escaping' \
                 'their antiquotations or adding a `defaultText`) or disable the sandboxed' \
                 'build for the failing module by setting `meta.buildDocsInSandbox = false`.'
-              echo -en "\e[0m"
+              printf '\e[0m'
               exit 1
             } >&2
         '';
@@ -158,8 +152,13 @@ in
     (mkRenamedOptionModule [ "programs" "info" "enable" ] [ "documentation" "info" "enable" ])
     (mkRenamedOptionModule [ "programs" "man"  "enable" ] [ "documentation" "man"  "enable" ])
     (mkRenamedOptionModule [ "services" "nixosManual" "enable" ] [ "documentation" "nixos" "enable" ])
+    (mkChangedOptionModule [ "documentation" "nixos" "extraModuleSources" ] [ "_module" "sources" ]
+      (config: mkAfter (map (root: { name = "_unknown"; inherit root; }) config.documentation.nixos.extraModuleSources)))
   ];
 
+  # needed for the documentation.nixos.extraModuleSources changed option module
+  meta.buildDocsInSandbox = false;
+
   options = {
 
     documentation = {
@@ -299,19 +298,6 @@ in
         '';
       };
 
-      nixos.extraModuleSources = mkOption {
-        type = types.listOf (types.either types.path types.str);
-        default = [ ];
-        description = lib.mdDoc ''
-          Which extra NixOS module paths the generated NixOS's documentation should strip
-          from options.
-        '';
-        example = literalExpression ''
-          # e.g. with options from modules in ''${pkgs.customModules}/nix:
-          [ pkgs.customModules ]
-        '';
-      };
-
     };
 
   };
diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index a80d4cabfec0..86662055222a 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -286,7 +286,6 @@ in {
             log_config = mkOption {
               type = types.path;
               default = ./synapse-log_config.yaml;
-              defaultText = lib.literalExpression "nixos/modules/services/matrix/synapse-log_config.yaml";
               description = lib.mdDoc ''
                 The file that holds the logging configuration.
               '';
