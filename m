From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] RFC 127: Initial implementation
Date: Sat, 11 Jun 2022 10:13:57 +0000
Message-ID: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272/commits/08d0536146a944bb9f1ac6bd10e571d93b9058e3
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/configuration.chapter.md |  53 +++++++
 pkgs/stdenv/generic/check-meta.nix | 216 +++++++++++++++++++++++++----
 pkgs/stdenv/generic/problems.nix   | 102 ++++++++++++++
 pkgs/top-level/config.nix          | 135 ++++++++++++++++--
 pkgs/top-level/default.nix         |  10 +-
 5 files changed, 472 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/stdenv/generic/problems.nix

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 8d246b117b05..acd678b9bb35 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -10,6 +10,8 @@ Nix comes with certain defaults about what packages can and cannot be installed,
 
 -   The package has known security vulnerabilities but has not or can not be updated for some reason, and a list of issues has been entered in to the package's `meta.knownVulnerabilities`.
 
+-   There are problems for packages which must be acknowledged, e.g. deprecation notices.
+
 Note that all this is checked during evaluation already, and the check includes any package that is evaluated. In particular, all build-time dependencies are checked. `nix-env -qa` will (attempt to) hide any packages that would be refused.
 
 Each of these criteria can be altered in the nixpkgs configuration.
@@ -169,6 +171,57 @@ There are several ways to tweak how Nix handles a package which has been marked
 
     Note that `permittedInsecurePackages` is only checked if `allowInsecurePredicate` is not specified.
 
+## Packages with problems {#sec-problems}
+
+A package may have several problems associated with it.
+These can be either manually declared in `meta.problems`, or automatically generated from its other `meta` attributes.
+Each problem has a name, a "kind", a message, and optionally a list of URLs.
+Not all kinds can be manually specified in `meta.problems`, and some kinds can exist only up to once per package.
+Currently, the following problem kinds are known (with more reserved to be added in the future):
+
+- "removal": The package is planned to be removed some time in the future. Unique.
+- "deprecated": The package relies on software which has reached its end of life.
+- "maintainerless": Automatically generated for packages with `meta.maintainers == []`. Unique, not manually specifiable.
+
+Each problem has a handler that deals with it, which can be one of "error", "warn" or "ignore".
+"error" will disallow evaluating a package, while "warn" will simply print a message to the log.
+
+The handler for problems can be specified using `config.problems.handlers.${packageName}.${problemName} = "${handler}";`.
+
+There is also the possibility to specify some generic matchers, which can set a handler for more than a specific problem of a specific package.
+This works through the `config.problems.matchers` option:
+
+```nix
+{
+  problems.matchers = [
+    # Fail to build any packages which are about to be removed anyway
+    {
+      kind = "removal";
+      handler = "error";
+    }
+
+    # Get warnings when using packages with no declared maintainers
+    {
+      kind = "maintainerless";
+      handler = "warn";
+    }
+
+    # You deeply care about this package and want to absolutely know when it has any problems
+    {
+      package = "hello";
+      handler = "error";
+    }
+  ];
+}
+```
+
+Matchers can match one or more of package name, problem name or problem kind.
+If multiple conditions are present, all must be met to match.
+If multiple matchers match a problem, then the highest severity handler will be chosen.
+The current default value contains `{ kind = "removal"; handler = "error"; }`, meaning that people will be notified about package removals in advance.
+
+Package names for both `problems.handlers` and `problems.matchers` are taken from `lib.getName`, which looks at the `pname` first and falls back to extracting the "pname" part from the `name` attribute.
+
 ## Modify packages via `packageOverrides` {#sec-modify-via-packageOverrides}
 
 You can define a function called `packageOverrides` in your local `~/.config/nixpkgs/config.nix` to override Nix packages. It must be a function that takes pkgs as an argument and returns a modified set of packages.
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63fd00d266e4..477a8590e3d0 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -4,13 +4,20 @@
 { lib, config, hostPlatform }:
 
 let
+  inherit (import ./problems.nix { inherit lib; })
+    problemKindsManual
+    problemKindsUnique'
+  ;
+  generateProblems =
+    (import ./problems.nix { inherit lib; }).generateProblems
+      { inherit hasNoMaintainers;}
+      config.problems;
+
   # If we're in hydra, we can dispense with the more verbose error
   # messages and make problems easier to spot.
   inHydra = config.inHydra or false;
-  # Allow the user to opt-into additional warnings, e.g.
-  # import <nixpkgs> { config = { showDerivationWarnings = [ "maintainerless" ]; }; }
-  showWarnings = config.showDerivationWarnings;
 
+  # Do not use this in new code, use `lib.getName` instead
   getName = attrs: attrs.name or ("${attrs.pname or "«name-missing»"}-${attrs.version or "«version-missing»"}");
 
   allowUnfree = config.allowUnfree
@@ -52,8 +59,7 @@ let
     hasLicense attrs &&
     isUnfree (lib.lists.toList attrs.meta.license);
 
-  hasNoMaintainers = attrs:
-    attrs ? meta.maintainers && (lib.length attrs.meta.maintainers) == 0;
+  hasNoMaintainers = pkg: lib.length (pkg.meta.maintainers or []) == 0;
 
   isMarkedBroken = attrs: attrs.meta.broken or false;
 
@@ -87,7 +93,6 @@ let
     allowInsecurePredicate attrs ||
     builtins.getEnv "NIXPKGS_ALLOW_INSECURE" == "1";
 
-
   isNonSource = sourceTypes: lib.lists.any (t: !t.isSource) sourceTypes;
 
   hasNonSourceProvenance = attrs:
@@ -124,22 +129,26 @@ let
     unsupported = remediate_allowlist "UnsupportedSystem" (x: "");
     blocklisted = x: "";
     insecure = remediate_insecure;
+    problem = remediate_problem;
     broken-outputs = remediateOutputsToInstall;
     unknown-meta = x: "";
     maintainerless = x: "";
   };
+
   remediation_env_var = allow_attr: {
     Unfree = "NIXPKGS_ALLOW_UNFREE";
     Broken = "NIXPKGS_ALLOW_BROKEN";
     UnsupportedSystem = "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM";
     NonSource = "NIXPKGS_ALLOW_NONSOURCE";
   }.${allow_attr};
+
   remediation_phrase = allow_attr: {
     Unfree = "unfree packages";
     Broken = "broken packages";
     UnsupportedSystem = "packages that are unsupported for this system";
     NonSource = "packages not built from source";
   }.${allow_attr};
+
   remediate_predicate = predicateConfigAttr: attrs:
     ''
 
@@ -150,8 +159,8 @@ let
         }
     '';
 
-    # flakeNote will be printed in the remediation messages below.
-    flakeNote = "
+  # flakeNote will be printed in the remediation messages below.
+  flakeNote = "
  Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
  (Flake) command, `--impure` must be passed in order to read this
  environment variable.
@@ -209,6 +218,59 @@ let
 
       '';
 
+  remediate_problem = pkg: let
+    pkgName = lib.getName pkg;
+
+    fullMessage = problem: (if problem.kind != problem.name then problem.kind + ": " else "") + problem.name + ": " + problem.message;
+    urlMessage = problem: let
+      urls = problem.urls or [];
+    in
+      lib.concatMapStrings (url: "\n  - " + url) urls;
+
+    printProblem = problem: "- " + fullMessage problem + urlMessage problem;
+
+    problems = generateProblems pkg;
+
+    ignorePattern = indentation: lib.pipe problems [
+      (lib.filter ({handler, ...}: handler == "error"))
+      (builtins.map ({name, ...}: ''"${pkgName}"."${name}" = "warn";''))
+      (lib.concatStringsSep ("\n" + indentation))
+    ];
+  in ''
+
+
+    Package problems:
+
+    ${lib.pipe problems [
+      (lib.filter ({handler, ...}: handler == "error"))
+      (builtins.map printProblem)
+      (lib.concatStringsSep "\n")
+    ]}
+
+    You can use it anyway by ignoring its problems, using one of the
+    following methods:
+
+    a) For `nixos-rebuild` you can add "warn" or "ignore" entries to
+      `nixpkgs.config.problems.handlers` inside configuration.nix,
+      like this:
+
+        {
+          nixpkgs.config.problems.handlers = {
+            ${ignorePattern "        "}
+          };
+        }
+
+    b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
+      "warn" or "ignore" to `problems.handlers` in
+      ~/.config/nixpkgs/config.nix, like this:
+
+        {
+          problems.handlers = {
+            ${ignorePattern "        "}
+          };
+        }
+  '';
+
   remediateOutputsToInstall = attrs: let
       expectedOutputs = attrs.meta.outputsToInstall or [];
       actualOutputs = attrs.outputs or [ "out" ];
@@ -237,14 +299,16 @@ let
         else throw;
     in handler msg;
 
-  handleEvalWarning = { meta, attrs }: { reason , errormsg ? "" }:
+  handleEvalWarning = { meta, attrs }: { reason, errormsg ? "" }:
     let
-      remediationMsg = (builtins.getAttr reason remediation) attrs;
-      msg = if inHydra then "Warning while evaluating ${getName attrs}: «${reason}»: ${errormsg}"
-        else "Package ${getName attrs} in ${pos_str meta} ${errormsg}, continuing anyway."
-             + (lib.optionalString (remediationMsg != "") "\n${remediationMsg}");
-      isEnabled = lib.findFirst (x: x == reason) null showWarnings;
-    in if isEnabled != null then builtins.trace msg true else true;
+      msg =
+        if inHydra then
+          "Warning while evaluating ${getName attrs}: «${reason}»: ${errormsg}"
+        else
+          "Package ${getName attrs} in ${pos_str meta} ${errormsg}, continuing anyway."
+      ;
+    in
+    builtins.trace msg true;
 
   # Deep type-checking. Note that calling `type.check` is not enough: see `lib.mkOptionType`'s documentation.
   # We don't include this in lib for now because this function is flawed: it accepts things like `mkIf true 42`.
@@ -256,6 +320,7 @@ let
   in eval.success;
 
   # TODO make this into a proper module and use the generic option documentation generation?
+  # Also, this would allow specifying default values instead of having to drag null checks across the entire file
   metaTypes = with lib.types; rec {
     # These keys are documented
     description = str;
@@ -278,6 +343,8 @@ let
     unfree = bool;
     unsupported = bool;
     insecure = bool;
+    # This is checked in more detail further down
+    problems = attrsOf (attrsOf anything);
     # TODO: refactor once something like Profpatsch's types-simple will land
     # This is currently dead code due to https://github.com/NixOS/nix/issues/2532
     tests = attrsOf (mkOptionType {
@@ -312,17 +379,84 @@ let
     badPlatforms = platforms;
   };
 
-  checkMetaAttr = k: v:
-    if metaTypes?${k} then
-      if typeCheck metaTypes.${k} v then
+  # Type of a meta.problems.* value
+  problemTypes = with lib.types; {
+    # Only allow some problem kinds to be used here in `meta`
+    kind = enum problemKindsManual;
+    message = str;
+    urls = listOf str;
+  };
+
+  # Check that a value matches a specific type. Returns an error message, or null if the check passed
+  checkMetaAttr = namespace: types: key: val:
+    if types ? ${key} then
+      if typeCheck types.${key} val then
         null
       else
-        "key 'meta.${k}' has invalid value; expected ${metaTypes.${k}.description}, got\n    ${
-          lib.generators.toPretty { indent = "    "; } v
+        "key '${namespace}.${key}' has invalid value; expected ${types.${key}.description}, got\n    ${
+          lib.generators.toPretty { indent = "    "; } val
         }"
     else
-      "key 'meta.${k}' is unrecognized; expected one of: \n  [${lib.concatMapStringsSep ", " (x: "'${x}'") (lib.attrNames metaTypes)}]";
-  checkMeta = meta: lib.optionals config.checkMeta (lib.remove null (lib.mapAttrsToList checkMetaAttr meta));
+      "key '${namespace}.${key}' is unrecognized; expected one of: \n  [${lib.concatMapStringsSep ", " (x: "'${x}'") (lib.attrNames types)}]"
+  ;
+
+  checkMeta =
+    meta:
+    # Basic attribute checks
+    lib.optionals config.checkMeta (
+      lib.remove null (
+        lib.mapAttrsToList (checkMetaAttr "meta" metaTypes) meta
+      )
+    )
+
+    # Extended checks for problems, as they do not fit the module system
+    ++ lib.optionals (meta ? problems) (
+
+      # Check problem kinds are correct
+      lib.pipe meta.problems [
+        (lib.mapAttrs (name: problem: { kind = name; } // problem))
+        (lib.mapAttrsToList (
+          name: problem:
+          lib.mapAttrsToList (checkMetaAttr "meta.problems.${name}" problemTypes) problem
+        ))
+        (lib.concatLists)
+        (lib.remove null)
+      ]
+
+      # Check that problem has a message (required field)
+      ++ lib.pipe meta.problems [
+        (lib.mapAttrsToList (
+          name: problem:
+          if problem ? message then
+            null
+          else
+            "key 'meta.problems.${name}.message' is missing"
+        ))
+        (lib.remove null)
+      ]
+
+      # Check that some problem kinds are unqiue
+      ++ lib.pipe meta.problems [
+        (lib.mapAttrs (name: problem: { kind = name; } // problem))
+        # Count the number of instances of each problem kind,
+        # returns an attrset mapping kind -> count
+        (lib.foldlAttrs
+          (count: name: problem:
+            count // { ${problem.kind} = (count.${problem.kind} or []) ++ [ name ]; }
+          )
+          {}
+        )
+        # We only care about those that must be unique
+        (builtins.intersectAttrs problemKindsUnique')
+        (lib.filterAttrs (_: names: builtins.length names > 1))
+        (lib.mapAttrsToList (
+          kind: names:
+          "keys [ ${
+            lib.concatMapStringsSep " " (name: "'meta.problems.${name}'") names
+          } ] all have the same problem kind, which is not allowed for kind '${kind}'"
+        ))
+      ]
+    );
 
   checkOutputsToInstall = attrs: let
       expectedOutputs = attrs.meta.outputsToInstall or [];
@@ -354,8 +488,12 @@ let
       unsupported = hasUnsupportedPlatform attrs;
       insecure = isMarkedInsecure attrs;
     } // (
+    # Check meta attribute types first, to make sure it is always called even when there are other issues
+    # Note that this is not a full type check and functions below still need to by careful about their inputs!
+    let res = checkMeta (attrs.meta or {}); in if res != [] then
+      { valid = "no"; reason = "unknown-meta"; errormsg = "has malformed metadata:${lib.concatMapStrings (x: "\n\t - " + x) res}"; }
     # --- Put checks that cannot be ignored here ---
-    if checkOutputsToInstall attrs then
+    else if checkOutputsToInstall attrs then
       { valid = "no"; reason = "broken-outputs"; errormsg = "has invalid meta.outputsToInstall"; }
 
     # --- Put checks that can be ignored here ---
@@ -365,6 +503,8 @@ let
       { valid = "no"; reason = "blocklisted"; errormsg = "has a blocklisted license (‘${showLicense attrs.meta.license}’)"; }
     else if hasDeniedNonSourceProvenance attrs then
       { valid = "no"; reason = "non-source"; errormsg = "contains elements not built from source (‘${showSourceType attrs.meta.sourceProvenance}’)"; }
+
+    # --- Put checks that can be ignored here ---
     else if !allowBroken && attrs.meta.broken or false then
       { valid = "no"; reason = "broken"; errormsg = "is marked as broken"; }
     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
@@ -382,11 +522,31 @@ let
          }
     else if !(hasAllowedInsecure attrs) then
       { valid = "no"; reason = "insecure"; errormsg = "is marked as insecure"; }
-
-    # --- warnings ---
-    # Please also update the type in /pkgs/top-level/config.nix alongside this.
-    else if hasNoMaintainers attrs then
-      { valid = "warn"; reason = "maintainerless"; errormsg = "has no maintainers"; }
+    # --- RFC 127 problems ---
+    # Please also update the type in pkgs/top-level/config.nix alongside this.
+    else
+    let
+      problems = (generateProblems attrs);
+      hasUnignoredProblems = lib.any ({handler, ...}: handler != "ignore") problems;
+      hasErrorProblems = lib.any ({handler, ...}: handler == "error") problems;
+    in
+    if hasUnignoredProblems then
+      {
+        valid = if hasErrorProblems then "no" else "warn";
+        reason = "problem";
+        errormsg =
+          if hasErrorProblems then
+            "has some problem that must be acknowledged"
+          else
+            "has the following problems: [ ${
+              lib.pipe problems [
+                (builtins.map (lib.getAttr "name"))
+                (builtins.map (x: ''"${x}"''))
+                (lib.concatStringsSep " ")
+              ]
+            } ]"
+        ;
+      }
     # -----
     else { valid = "yes"; });
 
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
new file mode 100644
index 000000000000..fd2e67e12047
--- /dev/null
+++ b/pkgs/stdenv/generic/problems.nix
@@ -0,0 +1,102 @@
+# Implementation of RFC 127
+
+{ lib }:
+
+rec {
+  # Problem handler levels
+  problemHandlers = [ "error" "warn" "ignore" ];
+
+  # Take the maximum (highest severity) problem handler
+  maxProblemHandler =
+    a: b:
+    if a == "error" || b == "error" then
+      "error"
+    else if a == "warn" || b == "warn" then
+      "warn"
+    else
+      "ignore"
+  ;
+
+  # Currently known list of known problem kinds. Keep up to date with pkgs/top-level/config.nix
+  problemKinds = [
+    "removal"
+    "deprecated"
+    "maintainerless"
+    "insecure"
+    "broken"
+    "unsupported"
+  ];
+
+  # Problem kinds that are currently allowed in `meta.problems`
+  problemKindsManual = [
+    "removal"
+    "deprecated"
+  ];
+
+  # Problem kinds that are only allowed up to once per package
+  problemKindsUnique = [
+    "removal"
+    "maintainerless"
+  ];
+  # Same thing but a set with null values (comes in handy at times)
+  problemKindsUnique' = lib.pipe problemKindsUnique [
+    (map (name: { inherit name; value = null; }))
+    lib.listToAttrs
+  ];
+
+  # Extract a list of problems from the derivation. Every problem has at least a `kind` and `message` field.
+  # generateProblems :: Derivation -> [{ name, kind, message, handler, … }]
+  generateProblems =
+    # Pass through helper functions from check-meta
+    { hasNoMaintainers }:
+    # config.problems
+    { handlers, matchers }:
+    pkg:
+    let
+      # Sometimes the name field of a derivation has some string context attached to it.
+      # This can happen for example if the name was generated from its src attribute, which is a derviation.
+      # In that case getName would fail with something like "the string 'run-test-trivial-overriding-bin-fail' is not allowed to refer to a store path (such as '!out!/nix/store/k9c8q6c11wsi0f8skafn3hj69rjynn7l-test-trivial-overriding-bin-fail.drv')"
+      # Using this is safe here because we only use the name for string comparisons, with no risk of it landing in a derivation.
+      pkgName = lib.getName (pkg // { name = builtins.unsafeDiscardStringContext pkg.name; });
+
+      # Take the problems plus add automatically generated ones
+      problems =
+        (pkg.meta.problems or {})
+        // lib.optionalAttrs (hasNoMaintainers pkg) {
+          maintainerless = {
+            message = "This package has no declared maintainer, i.e. an empty `meta.maintainers` attribute";
+          };
+        };
+
+      # Inject default values, since metaTypes can't do it for us currently
+      addDefaults = name: problem: { inherit name; kind = name; } // problem;
+
+      # Determine the handler level from config for this problem
+      addHandler = problem:
+        let
+          handler =
+            # Try to find an explicit handler
+            (handlers.${pkgName} or {}).${problem.name}
+            # Fall back, iterating through the matchers
+            or (
+              lib.pipe matchers [
+                # Find matches
+                (lib.filter
+                  (matcher:
+                    (if matcher.name != null then problem.name == matcher.name else true)
+                    && (if matcher.kind != null then problem.kind == matcher.kind else true)
+                    && (if matcher.package != null then pkgName == matcher.package else true)
+                  )
+                )
+                # Extract handler level
+                (builtins.map (lib.getAttr "handler"))
+                # Take the strongest matched handler level
+                (lib.foldl' maxProblemHandler "ignore")
+              ]
+            );
+        in
+        problem // { inherit handler; };
+    in
+    builtins.map addHandler
+      (lib.mapAttrsToList addDefaults problems);
+}
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 5e25231d957c..200acf21124f 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -25,11 +25,18 @@ let
       internal = true;
     };
 
+    # Should be replaced by importing <nixos/modules/misc/assertions.nix> in the future
+    # see also https://github.com/NixOS/nixpkgs/pull/207187
     warnings = mkOption {
       type = types.listOf types.str;
       default = [];
       internal = true;
     };
+    assertions = mkOption {
+      type = types.listOf types.anything;
+      default = [];
+      internal = true;
+    };
 
     /* Config options */
 
@@ -123,21 +130,6 @@ let
       feature = "build packages with CUDA support by default";
     };
 
-    showDerivationWarnings = mkOption {
-      type = types.listOf (types.enum [ "maintainerless" ]);
-      default = [];
-      description = lib.mdDoc ''
-        Which warnings to display for potentially dangerous
-        or deprecated values passed into `stdenv.mkDerivation`.
-
-        A list of warnings can be found in
-        [/pkgs/stdenv/generic/check-meta.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/check-meta.nix).
-
-        This is not a stable interface; warnings may be added, changed
-        or removed without prior notice.
-      '';
-    };
-
     checkMeta = mkOption {
       type = types.bool;
       default = false;
@@ -145,6 +137,92 @@ let
         Whether to check that the `meta` attribute of derivations are correct during evaluation time.
       '';
     };
+
+    problems =
+      let
+        inherit (import ../stdenv/generic/problems.nix { inherit lib; }) problemHandlers problemKinds;
+        handlerType = types.enum problemHandlers;
+        problemKindType = types.enum problemKinds;
+      in
+      {
+        handlers = mkOption {
+          type = with types; attrsOf (attrsOf handlerType);
+          default = {};
+          description = ''
+            Specify how to handle packages with problems.
+            Each key has the format `packageName.problemName`, each value is one of "error", "warn" or "ignore".
+
+            This option takes precedence over anything in `problems.matchers`.
+
+            Package names are taken from `lib.getName`, which looks at the `pname` first and falls back to extracting the "pname" part from the `name` attribute.
+
+            See <link xlink:href="https://nixos.org/manual/nixpkgs/stable/#sec-ignore-problems">Installing packages with problems</link> in the NixOS manual.
+          '';
+        };
+
+        matchers = mkOption {
+          type = types.listOf (
+            types.submodule ({config, ...}: {
+              options = {
+                package = mkOption {
+                  type = types.nullOr types.str;
+                  description = "Match problems of packages with this name";
+                  default = null;
+                };
+                name = mkOption {
+                  type = types.nullOr types.str;
+                  description = "Match problems with this problem name";
+                  default = null;
+                };
+                kind = mkOption {
+                  type = types.nullOr problemKindType;
+                  description = "Match problems of this problem kind";
+                  default = null;
+                };
+                handler = mkOption {
+                  type = handlerType;
+                  description = "Specify the handler for matched problems";
+                };
+
+                # Temporary hack to get assertions in submodules, see global assertions below
+                assertions = mkOption {
+                  type = types.listOf types.anything;
+                  default = [];
+                  internal = true;
+                };
+              };
+              config = {
+                assertions = [
+                  {
+                    assertion = !(config.package != null && config.name != null);
+                    message = ''A matcher cannot match on both a package and problem name as this would not be a wildcard, for that use `problems.handlers = { ${toString config.package}.${toString config.name} = "${toString config.handler}"; };` instead'';
+                  }
+                ];
+              };
+            })
+          );
+          default = [];
+          description = ''
+            A more powerful and less ergonomic version of `problems.handlers`.
+            Each value is a matcher, that may match onto certain properties of a problem and specify a handler for them.
+
+            If multiple matchers match a problem, the handler with the highest severity (error > warn > ignore) will be used.
+            Values in `problems.handlers` always take precedence over matchers.
+
+            Any matchers must not contain both a `package` and `name` field, for this should be handled by using `problems.handlers` instead.
+          '';
+          example = [
+            {
+              kind = "maintainerless";
+              handler = "warn";
+            }
+            {
+              package = "myPackageICareAbout";
+              handler = "error";
+            }
+          ];
+        };
+      };
   };
 
 in {
@@ -157,12 +235,39 @@ in {
         in r // { _undeclared = r; };
     };
 
+  imports = [
+    (mkRemovedOptionModule ["showDerivationWarnings"] "See `config.problems.matchers` and the respective documentation. Be aware that the semantics have changed!")
+  ];
+
+
   inherit options;
 
   config = {
     warnings = lib.optionals config.warnUndeclaredOptions (
       lib.mapAttrsToList (k: v: "undeclared Nixpkgs option set: config.${k}") config._undeclared or {}
     );
+
+    assertions =
+      # Collect the assertions from the problems.matchers.* submodules, propagate them into here
+      lib.concatMap (matcher: matcher.assertions) config.problems.matchers;
+
+    # Put the default value for matchers in here (as in, not as an *actual* mkDefault default value),
+    # to force it being merged with any custom values instead of being overridden.
+    problems.matchers = [
+      # Be loud and clear about package removals
+      {
+        kind = "removal";
+        handler = "error";
+      }
+      {
+        kind = "maintainerless";
+        handler = "ignore";
+      }
+      # Wildcard for everything else
+      {
+        handler = "ignore";
+      }
+    ];
   };
 
 }
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index ba00e78ce2e6..91027ac9be62 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -86,7 +86,15 @@ in let
   };
 
   # take all the rest as-is
-  config = lib.showWarnings configEval.config.warnings configEval.config;
+  config =
+    let
+      failedAssertions = map (x: x.message) (lib.filter (x: !x.assertion) configEval.config.assertions);
+    in
+    if failedAssertions != []
+      then throw "\nFailed assertions:\n${lib.concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
+    else
+      lib.showWarnings configEval.config.warnings configEval.config
+  ;
 
   # A few packages make a new package set to draw their dependencies from.
   # (Currently to get a cross tool chain, or forced-i686 package.) Rather than
