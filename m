From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] RFC 148 survey
Date: Mon, 19 Jun 2023 13:05:53 +0000
Message-ID: <238579.patch.3bb9a1f5efec@nixpkgs.nixlore.dev>
In-Reply-To: <238579@nixpkgs.nixlore.dev>
References: <238579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238579/commits/3bb9a1f5efec116a5cf196485542e77b42945ebf
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix                         |  45 +--
 lib/filesystem.nix                            |  42 ++-
 lib/licenses.nix                              |  26 +-
 lib/lists.nix                                 |   2 +-
 lib/meta.nix                                  |   7 +-
 lib/systems/doubles.nix                       |   7 +-
 lib/systems/inspect.nix                       |   7 +-
 lib/systems/parse.nix                         |   5 +-
 methodology.md                                | 324 ++++++++++++++++++
 nixos/modules/services/misc/autosuspend.nix   |   6 +-
 nixos/modules/services/misc/paperless.nix     |   2 +-
 nixos/modules/services/monitoring/grafana.nix |   2 +-
 nixos/modules/services/networking/3proxy.nix  |   8 +-
 nixos/modules/system/boot/initrd-network.nix  |   2 +-
 .../os-specific/linux/device-tree/default.nix |   2 +-
 15 files changed, 409 insertions(+), 78 deletions(-)
 create mode 100644 methodology.md

diff --git a/lib/customisation.nix b/lib/customisation.nix
index fe32e890f357..e6b213f86f5d 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -37,9 +37,9 @@ rec {
      see the nixpkgs manual for more information on overriding.
   */
   overrideDerivation = drv: f:
-    let
-      newDrv = derivation (drv.drvAttrs // (f drv));
-    in lib.flip (extendDerivation (builtins.seq drv.drvPath true)) newDrv (
+      # The new derivation
+      derivation (drv.drvAttrs // (f drv))
+      |> extendDerivation (builtins.seq drv.drvPath true) (
       { meta = drv.meta or {};
         passthru = if drv ? passthru then drv.passthru else {};
       }
@@ -80,14 +80,14 @@ rec {
       result = f origArgs;
 
       # Creates a functor with the same arguments as f
-      copyArgs = g: lib.setFunctionArgs g (lib.functionArgs f);
+      copyArgs = g: lib.setFunctionArgs g <| lib.functionArgs f;
       # Changes the original arguments with (potentially a function that returns) a set of new attributes
       overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
 
       # Re-call the function but with different arguments
-      overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
+      overrideArgs = copyArgs (newArgs: makeOverridable f <| overrideWith newArgs);
       # Change the result of the function call by applying g to it
-      overrideResult = g: makeOverridable (copyArgs (args: g (f args))) origArgs;
+      overrideResult = g: origArgs |> copyArgs (args: g (f args)) |> makeOverridable;
     in
       if builtins.isAttrs result then
         result // {
@@ -136,25 +136,26 @@ rec {
 
       # A list of argument names that the function requires, but
       # wouldn't be passed to it
-      missingArgs = lib.attrNames
-        # Filter out arguments that have a default value
-        (lib.filterAttrs (name: value: ! value)
+      missingArgs = allArgs
+        |> lib.attrNames
         # Filter out arguments that would be passed
-        (removeAttrs fargs (lib.attrNames allArgs)));
+        |> removeAttrs fargs
+        # Filter out arguments that have a default value
+        |> lib.filterAttrs (name: value: ! value)
+        lib.attrNames;
 
       # Get a list of suggested argument names for a given missing one
-      getSuggestions = arg: lib.pipe (autoArgs // args) [
-        lib.attrNames
+      getSuggestions = arg: (autoArgs // args)
+        |> lib.attrNames
         # Only use ones that are at most 2 edits away. While mork would work,
         # levenshteinAtMost is only fast for 2 or less.
-        (lib.filter (lib.strings.levenshteinAtMost 2 arg))
+        |>  lib.filter (lib.strings.levenshteinAtMost 2 arg)
         # Put strings with shorter distance first
-        (lib.sort (x: y: lib.strings.levenshtein x arg < lib.strings.levenshtein y arg))
+        |>  lib.sort (x: y: lib.strings.levenshtein x arg < lib.strings.levenshtein y arg)
         # Only take the first couple results
-        (lib.take 3)
+        |> lib.take 3
         # Quote all entries
-        (map (x: "\"" + x + "\""))
-      ];
+        |> map (x: "\"" + x + "\"");
 
       prettySuggestions = suggestions:
         if suggestions == [] then ""
@@ -275,10 +276,12 @@ rec {
     let self = f self // {
           newScope = scope: newScope (self // scope);
           callPackage = self.newScope {};
-          overrideScope = g: lib.warn
-            "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern."
-            (makeScope newScope (lib.fixedPoints.extends (lib.flip g) f));
-          overrideScope' = g: makeScope newScope (lib.fixedPoints.extends g f);
+          overrideScope = g:
+            lib.fixedPoints.extends (lib.flip g) f
+            |> makeScope newScope
+            |> lib.warn
+            "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern.";
+          ovˍerrideScope' = g: makeScope newScope <| lib.fixedPoints.extends g f;
           packages = f;
         };
     in self;
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 4860d4d02a77..aea10edc9475 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -98,19 +98,13 @@ in
   haskellPathsInDir =
     # The directory within to search
     root:
-    let # Files in the root
-        root-files = builtins.attrNames (builtins.readDir root);
-        # Files with their full paths
-        root-files-with-paths =
-          map (file:
-            { name = file; value = root + "/${file}"; }
-          ) root-files;
-        # Subdirectories of the root with a cabal file.
-        cabal-subdirs =
-          builtins.filter ({ name, value }:
-            builtins.pathExists (value + "/${name}.cabal")
-          ) root-files-with-paths;
-    in builtins.listToAttrs cabal-subdirs;
+      # Files in the root
+      builtins.attrNames (builtins.readDir root)
+      # Files with their full paths
+      |> map (file: { name = file; value = root + "/${file}"; })
+      # Subdirectories of the root with a cabal file.
+      |> builtins.filter ({ name, value }: builtins.pathExists (value + "/${name}.cabal"))
+      |> builtins.listToAttrs;
   /*
     Find the first directory containing a file matching 'pattern'
     upward from a given 'file'.
@@ -124,9 +118,11 @@ in
     # The file to start searching upward from
     file:
     let go = path:
-          let files = builtins.attrNames (builtins.readDir path);
-              matches = builtins.filter (match: match != null)
-                          (map (builtins.match pattern) files);
+          let
+            matches = builtins.readDir path
+              |> builtins.attrNames
+              |> map (builtins.match pattern)
+              |> builtins.filter (match: match != null)
           in
             if builtins.length matches != 0
               then { inherit path matches; }
@@ -149,11 +145,13 @@ in
   listFilesRecursive =
     # The path to recursively list
     dir:
-    lib.flatten (lib.mapAttrsToList (name: type:
-    if type == "directory" then
-      lib.filesystem.listFilesRecursive (dir + "/${name}")
-    else
-      dir + "/${name}"
-  ) (builtins.readDir dir));
+    builtins.readDir dir
+    |> lib.mapAttrsToList (name: type:
+      if type == "directory" then
+        lib.filesystem.listFilesRecursive (dir + "/${name}")
+      else
+        dir + "/${name}"
+    )
+    |> lib.flatten;
 
 }
diff --git a/lib/licenses.nix b/lib/licenses.nix
index 227bf6d0a3f4..57556aa9f44d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -6,20 +6,18 @@ lib.mapAttrs (lname: lset: let
     free = true; # Most of our licenses are Free, explicitly declare unfree additions as such!
     deprecated = false;
   };
-
-  mkLicense = licenseDeclaration: let
-    applyDefaults = license: defaultLicense // license;
-    applySpdx = license:
-      if license ? spdxId
-      then license // { url = "https://spdx.org/licenses/${license.spdxId}.html"; }
-      else license;
-    applyRedistributable = license: { redistributable = license.free; } // license;
-  in lib.pipe licenseDeclaration [
-    applyDefaults
-    applySpdx
-    applyRedistributable
-  ];
-in mkLicense lset) ({
+  applyDefaults = license: defaultLicense // license;
+  applySpdx = license:
+    if license ? spdxId
+    then license // { url = "https://spdx.org/licenses/${license.spdxId}.html"; }
+    else license;
+  applyRedistributable = license: { redistributable = license.free; } // license;
+in
+  lset
+    |> applyDefaults
+    |> applySpdx
+    |> applyRedistributable
+) ({
   /* License identifiers from spdx.org where possible.
    * If you cannot find your license here, then look for a similar license or
    * add it to this list. The URL mentioned above is a good source for inspiration.
diff --git a/lib/lists.nix b/lib/lists.nix
index 5d9af0cf7114..d97eb2cdd70c 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -383,7 +383,7 @@ rec {
        groupBy' builtins.add 0 (x: boolToString (x > 2)) [ 5 1 2 3 4 ]
        => { true = 12; false = 3; }
   */
-  groupBy' = op: nul: pred: lst: mapAttrs (name: foldl op nul) (groupBy pred lst);
+  groupBy' = op: nul: pred: lst: lst |> groupBy pred |> mapAttrs (name: foldl op nul);
 
   groupBy = builtins.groupBy or (
     pred: foldl' (r: e:
diff --git a/lib/meta.nix b/lib/meta.nix
index 5fd55c4e90d6..da15cc46e9f6 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -124,8 +124,11 @@ rec {
   */
   getLicenseFromSpdxId =
     let
-      spdxLicenses = lib.mapAttrs (id: ls: assert lib.length ls == 1; builtins.head ls)
-        (lib.groupBy (l: lib.toLower l.spdxId) (lib.filter (l: l ? spdxId) (lib.attrValues lib.licenses)));
+      spdxLicenses = lib.licenses
+        |> lib.attrValues
+        |> lib.filter (l: l ? spdxId)
+        |> lib.groupBy (l: lib.toLower l.spdxId)
+        |> lib.mapAttrs (id: ls: assert lib.length ls == 1; builtins.head ls);
     in licstr:
       spdxLicenses.${ lib.toLower licstr } or (
         lib.warn "getLicenseFromSpdxId: No license matches the given SPDX ID: ${licstr}"
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 66bf3d872bee..12e2faacf1db 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -58,9 +58,10 @@ let
     "x86_64-windows" "i686-windows"
   ];
 
-  allParsed = map parse.mkSystemFromString all;
-
-  filterDoubles = f: map parse.doubleFromSystem (lists.filter f allParsed);
+  filterDoubles = f: all
+    |> map parse.mkSystemFromString
+    |> lists.filter f
+    |> map parse.doubleFromSystem;
 
 in {
   inherit all;
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 89e9f4231d97..48c644208642 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -31,9 +31,10 @@ rec {
     ];
     isx86          = { cpu = { family = "x86"; }; };
     isAarch32      = { cpu = { family = "arm"; bits = 32; }; };
-    isArmv7        = map ({ arch, ... }: { cpu = { inherit arch; }; })
-                       (lib.filter (cpu: lib.hasPrefix "armv7" cpu.arch or "")
-                         (lib.attrValues cpuTypes));
+    isArmv7        = cpuTypes
+                      |> lib.attrValues
+                      |> lib.filter (cpu: lib.hasPrefix "armv7" cpu.arch or "")
+                      |> map ({ arch, ... }: { cpu = { inherit arch; }; });
     isAarch64      = { cpu = { family = "arm"; bits = 64; }; };
     isAarch        = { cpu = { family = "arm"; }; };
     isMicroBlaze   = { cpu = { family = "microblaze"; }; };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6eb4f27cc519..5f7ffd9d3f9d 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -480,7 +480,10 @@ rec {
 
   in mkSystem parsed;
 
-  mkSystemFromString = s: mkSystemFromSkeleton (mkSkeletonFromList (lib.splitString "-" s));
+  mkSystemFromString = s: s
+    |> lib.splitString "-"
+    |> mkSkeletonFromList
+    |> mkSystemFromSkeleton;
 
   kernelName = kernel:
     kernel.name + toString (kernel.version or "");
diff --git a/methodology.md b/methodology.md
new file mode 100644
index 000000000000..3525955a156b
--- /dev/null
+++ b/methodology.md
@@ -0,0 +1,324 @@
+# Survey of potential `<|` and `|>` usage in Nixpkgs
+
+The idea is to pick some random representative sample of Nixpkgs file, and try to find function calls that would improve by using `<|` or `|>`.
+Deciding what is an improvement is tricky, and there are a lot of situations where one could use the operators but whether that's better or not can be a matter of taste.
+
+Especially, there are many cases where the usage of the operator can replace a set of parentheses, however not all parentheses are "bad".
+Therefore, I try to limit myself to more obvious cases.
+Also, sometimes, either operator would be an improvement, but which one to use is a matter of taste.
+
+Additionally, whether or not a change is an improvement depends on the used code formatting style and its interactions with it.
+For example, a couple of lines in Nixpkgs use `flip` in order to swap the arguments, but only to improve formatting and not out of necessity.
+Those can usually be improved by removing the `flip` using `<|` before the last argument instead.
+I am going to try to be faithful to the style currently used in any file, although I'd like to mention that using the operators can provide some interesting formatting improvements with the currently WIP style proposal from the Formatting RFC. (TODO: expand on this once it's less WIP)
+
+On a last note, some code examples may profit from using one of the new operators but doing so would require touching a couple more lines.
+Examples are let bindings which only exist for the purpose of reducing parentheses, but which could be inlined with the use of piping.
+Some of that code would simply have been written differently in the first place.
+I try to do these kind of changes where possible, however it is very difficult since I am not familiar with the existing code so I might miss a lot of opportunities.
+
+To summarize, I've been extremely conservative about any changes and strongly biased towards status quo in situations where there is not much of a difference between the options. (I might also have missed a couple of instances.)
+Among many others, the following code patterns would be applicable to piping yet were not changed in this experiment
+(f, g, h, ... are function names, a, b, c, ... are argument names, capital letters indicate multiline expressions):
+
+```nix
+f (g a)
+# f <| g a
+# f <| g <| a
+# a |> g |> f
+# g a |> f
+
+f a (g b)
+# f a <| g b
+# f a <| g <| b
+# b |> g |> f a
+# g b |> f a
+
+f A B
+# f A
+#   <| B
+```
+
+Piping has been done in these cases (not exhaustive):
+
+```nix
+f (g a b)
+# f <| g a b
+# f <| g a <| b
+# g a b |> f
+# b |> g a |> f
+
+f a (g b c)
+# f a <| g b c
+# f a <| g b <| c
+# g b c |> f a
+# c |> g b |> f a
+
+f (g (h a b))
+# f <| g <| h a b
+# f <| g <| h a <| b
+# b |> h a |> g |> f
+# h a b |> g |> f
+
+f a B c
+# c |> f a B
+# f a B
+#   <| c
+```
+
+The comments describe different ways the given expression could be transformed using pipe operators.
+While some of them may look nonsensical here, all of them have their uses depending on what the code does and how large the individual sub-expressions actually are.
+
+## Experiment 1
+
+Take a look at 10 random files from `pkgs`, and 5 from `lib` and `nixos`, respectively.
+
+Commands run to choose files at random:
+
+```
+fd -g "**.nix" pkgs | shuf -n 10 | sort
+fd -g "**.nix" nixos | shuf -n 5 | sort
+fd -g "**.nix" lib | shuf -n 5 | sort
+```
+
+Chosen files:
+
+- `pkgs/applications/networking/cluster/nixops/poetry-git-overlay.nix`
+- `pkgs/applications/office/activitywatch/wrapper.nix`
+- `pkgs/development/compilers/gerbil/gerbil-crypto.nix`
+- `pkgs/development/libraries/qt-5/modules/qtdatavis3d.nix`
+- `pkgs/development/ocaml-modules/camlimages/default.nix`
+- `pkgs/development/python-modules/py-bip39-bindings/default.nix`
+- `pkgs/development/python-modules/pyxnat/default.nix`
+- `pkgs/development/tools/misc/usb-modeswitch/default.nix`
+- `pkgs/os-specific/linux/device-tree/default.nix`
+  - Usage of `flip` can be replaced by `|>`
+    - Note that `flip` here was used to improve formatting and not out of necessity
+- `pkgs/servers/icingaweb2/ipl.nix`
+- `nixos/modules/installer/netboot/netboot-base.nix`
+- `nixos/modules/services/hardware/auto-cpufreq.nix`
+- `nixos/modules/services/monitoring/grafana.nix`
+  - Parentheses can be replaced by `<|` or a two-`|>` pipeline when flipping the order
+- `nixos/modules/services/x11/desktop-managers/gnome.nix`
+- `nixos/tests/buildkite-agents.nix`
+- `lib/tests/modules/declare-lazyAttrsOf.nix`
+- `lib/tests/modules/define-module-check.nix`
+- `lib/tests/modules/define-value-int-positive.nix`
+- `lib/tests/modules/disable-declare-enable.nix`
+- `lib/tests/modules/import-from-store.nix`
+
+Only two changes were made here. It is to note that many of the files are rather simple and short, so there simply is no need.
+Both changes happened in comparatively large and complex files.
+
+## Experiment 2
+
+This time, filter out files with less than 100 lines of code as "trivial". Also double the sampling size.
+
+Commands:
+
+```
+# Filterin is done by a silly grep on lines with at least three consecutive digits
+fd -g "**.nix" pkgs  | xargs wc -l --total=never | rg '^\s*\d{3,} ' | shuf -n 20 | sort
+fd -g "**.nix" nixos | xargs wc -l --total=never | rg '^\s*\d{3,} ' | shuf -n 10 | sort
+fd -g "**.nix" lib   | xargs wc -l --total=never | rg '^\s*\d{3,} ' | shuf -n 10 | sort
+```
+
+Chosen files:
+
+- `pkgs/development/misc/haskell/hasura/graphql-engine.nix`
+- `pkgs/development/tools/comby/default.nix`
+- `pkgs/development/compilers/ponyc/default.nix`
+- `pkgs/tools/security/tracee/default.nix`
+- `pkgs/development/python-modules/cypherpunkpay/default.nix`
+- `pkgs/development/libraries/amdvlk/default.nix`
+- `pkgs/applications/networking/p2p/freenet/default.nix`
+- `pkgs/applications/video/streamlink-twitch-gui/bin.nix`
+- `pkgs/tools/graphics/gmic-qt/default.nix`
+  - `lib.assertMsg` call could make use of piping, although it wouldn't be a big improvement
+- `pkgs/servers/windmill/default.nix`
+- `pkgs/applications/video/manim/default.nix`
+- `pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix`
+- `pkgs/top-level/lua-packages.nix`
+- `pkgs/applications/networking/instant-messengers/teams/default.nix`
+- `pkgs/applications/networking/instant-messengers/zoom-us/default.nix`
+- `pkgs/tools/networking/curl/default.nix`
+- `pkgs/desktops/deepin/go-package/startdde/deps.nix`
+- `pkgs/development/compilers/llvm/7/default.nix`
+- `pkgs/development/compilers/llvm/11/default.nix`
+- `pkgs/applications/editors/rstudio/yarndeps.nix`
+- `nixos/tests/caddy.nix`
+- `nixos/modules/system/boot/initrd-network.nix`
+  - Parentheses can be replaced by `<|` or two `|>`. The latter additionally allows removing parentheses around one of the arguments.
+- `nixos/modules/services/networking/gnunet.nix`
+- `nixos/modules/services/cluster/hadoop/yarn.nix`
+- `nixos/modules/services/misc/etebase-server.nix`
+- `nixos/tests/postgresql.nix`
+- `nixos/modules/services/misc/autosuspend.nix`
+  - Has some deeply nested function calls, although due to a lambda abstraction only an inner layer can be converted
+  - Has a classic `f (g (h a))` pipeable function call
+- `nixos/modules/services/networking/3proxy.nix`
+  - Has two `concatMapStringsSep` calls where the mapper is very long, hiding the last argument input. It can be moved to the front of the call with `|>`. This is one of the situations where one might have used a `flip` to do the same thing.
+  - Off-topic: I'd like to forbid nesting string interpolations this deeply; this is atrocious
+- `nixos/modules/services/misc/paperless.nix`
+  - One applicable `f a (g b c)` call
+- `nixos/modules/virtualisation/libvirtd.nix`
+- `lib/licenses.nix`
+  - One use of `lib.pipe` can be replaced with `|>` calls
+  - One let binding can be inlined together with some function calls, although this is unrelated to piping
+- `lib/fixed-points.nix`
+- `lib/systems/inspect.nix`
+  - `f a (g b (h c))` function call
+- `lib/systems/doubles.nix`
+  - Has two function calls which could be changed but are not really worth it. However, one is exclusively used in the other, so inlining results in a neat combined pipeline.
+- `lib/meta.nix`
+  - Has a deeply nested and complex function call of kind `f a (g b (h c (i d)))`, a prime use case for a long pipeline
+- `lib/filesystem.nix`
+  - Has a pipeline equivalent written out in form of a let binding, can be converted. The first call in the resulting pipe has the form `f (g a)` and could thus split into the pipe too, however due to a code comment I kept it as a single unit instead.
+  - One more such let binding and another nested function call
+- `lib/customisation.nix`
+  - Contains one long `lib.pipe` call
+  - Two `flip` calls, one of them can be replaced by a pipe while simultaneously inlining a let binding
+  - A lot of various nested function calls that can be piped
+  - Probably some more potential by inlining some attributes in let bindings, which I didn't do
+- `lib/systems/examples.nix`
+- `lib/systems/parse.nix`
+  - One `f (g (h a b))` call
+- `lib/lists.nix`
+  - A lot of interesting function calls, however none of them were really interesting for piping despite deep nesting. This is a combination of short expressions that fit one line, and functions with two arguments that are similar in shape, thus special-casing one of them for a pipe would make no sense.
+
+## Experiment 3
+
+The previous experiments got me curious about how `flip` is used in Nixpkgs.
+So let's grep for it and have a look.
+
+- `nixos/lib/systemd-lib.nix`
+  - `flip all (splitString ":" s) (bytes: …)`, used to move the long lambda to the end
+  - `lib/customisation.nix` see above. The non-pipable flip call is on a single function argument, and itself passed to a function again, so it's very likely necessary here
+- `nixos/lib/testing/network.nix`
+  - Move the lambda of `concatMapStrings` to the end
+- `pkgs/top-level/stage.nix`
+  - `lib.foldl' (lib.flip lib.extends) (self: {}) …` As in `lib/customisation.nix`, `extends` is involved in the flip, although this time as argument and not as called function.
+- `pkgs/top-level/release-lib.nix`,
+  `pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix`,
+  `pkgs/tools/security/pinentry/default.nix`,
+  `pkgs/tools/nix/nix-init/get-nix-license.nix`,
+  - move lambda of `lib.mapAttrs'`/`lib.mapAttrs`/`map`/`concatMapAttrs` to the end
+- `pkgs/tools/nix/nix-init/get-nix-license.nix`
+  - `flip pipe` for point-free function (instead of `arg: pipe arg […]`)
+- `pkgs/top-level/coq-packages.nix`
+  - Partially apply a function in its second argument, pass the result as lambda to `makeScope`
+- `lib/types.nix`
+  - Partially apply a function in its second argument
+- `nixos/modules/config/shells-environment.nix`,
+  `nixos/modules/config/users-groups.nix`,
+  `nixos/lib/make-options-doc/default.nix`,
+  `nixos/tests/initrd-secrets.nix`
+  - `mapAttrs`/`mapAttrsToList`/`map`/`genAttrs`, again
+- `nixos/tests/lvm2/default.nix`
+  - One flip of an import call to fix the second argument, unclear what the first one is.
+  - Two flip calls on `concatMap` and `mapAttrsToList` to move the long argument to the end
+- `nixos/tests/networking.nix`,
+  `nixos/modules/config/system-environment.nix`,
+  `nixos/tests/wireguard/default.nix`,
+  `nixos/modules/system/boot/modprobe.nix`,
+  `nixos/modules/system/boot/initrd-ssh.nix`,
+  `nixos/modules/system/boot/loader/grub/grub.nix`,
+  `nixos/modules/virtualisation/qemu-vm.nix`,
+  `nixos/modules/tasks/network-interfaces-systemd.nix`,
+  `nixos/modules/tasks/network-interfaces.nix`,
+  `nixos/modules/tasks/network-interfaces-scripted.nix`,
+  `nixos/modules/tasks/filesystems.nix`,
+  `nixos/modules/programs/ssh.nix`,
+  `nixos/modules/services/mail/sympa.nix`,
+  `nixos/modules/system/boot/networkd.nix`,
+  `nixos/modules/programs/yabar.nix`,
+  `nixos/modules/services/mail/mailman.nix`,
+  `nixos/modules/services/web-apps/bookstack.nix`,
+  `nixos/modules/services/web-apps/keycloak.nix`,
+  `nixos/modules/services/x11/xserver.nix`,
+  `nixos/modules/services/web-servers/nginx/default.nix`,
+  `nixos/modules/services/security/authelia.nix`,
+  `nixos/modules/services/security/privacyidea.nix`,
+  `nixos/modules/services/web-apps/monica.nix`,
+  `nixos/modules/services/web-apps/discourse.nix`,
+  `nixos/modules/services/security/fail2ban.nix`,
+  `nixos/modules/services/web-apps/snipe-it.nix`
+  - Swapping argument order of various lib functions to move the longest argument to the end
+- `nixos/modules/services/monitoring/grafana.nix`,
+  - Partially apply a function in its second argument
+- `nixos/modules/services/monitoring/parsedmarc.nix`,
+  `nixos/modules/services/networking/supybot.nix`,
+  `nixos/modules/services/networking/dhcpd.nix`,
+  `nixos/modules/services/networking/firewall-iptables.nix`,
+  `nixos/modules/services/networking/i2pd.nix`,
+  `nixos/modules/services/networking/jitsi-videobridge.nix`,
+  `nixos/modules/services/networking/supplicant.nix`,
+  `nixos/modules/services/networking/tinc.nix`,
+  `nixos/modules/services/networking/wpa_supplicant.nix`,
+  `nixos/modules/services/networking/pdns-recursor.nix`,
+  `nixos/modules/services/networking/consul.nix`,
+  `nixos/modules/services/misc/geoipupdate.nix`,
+  `nixos/modules/services/networking/ncdns.nix`,
+  `nixos/modules/services/misc/xmr-stak.nix`,
+  `nixos/modules/services/security/opensnitch.nix`,
+  `nixos/modules/services/misc/gitlab.nix`,
+  `nixos/modules/services/monitoring/ups.nix`,
+  `nixos/modules/services/monitoring/unpoller.nix`,
+  `nixos/modules/services/networking/ssh/sshd.nix`,
+  `nixos/modules/services/network-filesystems/tahoe.nix`
+  - More of the same
+- `nixos/modules/services/networking/hylafax/systemd.nix`,
+  `pkgs/development/libraries/science/math/cudnn/generic.nix`
+  - Flipped pipe
+- `nixos/modules/services/monitoring/prometheus/exporters.nix`,
+  `nixos/modules/services/networking/jibri/default.nix`,
+  `nixos/modules/services/databases/cassandra.nix`,
+  `nixos/modules/services/continuous-integration/github-runners.nix`,
+  `pkgs/stdenv/generic/make-derivation.nix`
+  - Business as usual
+- `pkgs/stdenv/adapters.nix`,
+  `pkgs/servers/irc/inspircd/default.nix`,
+  `nixos/doc/manual/default.nix`
+  - Partially apply a function's second argument
+- `nixos/modules/hardware/device-tree.nix`,
+  `nixos/modules/services/monitoring/thanos.nix`,
+  `nixos/maintainers/option-usages.nix`,
+  `pkgs/servers/http/nginx/generic.nix`,
+  `pkgs/os-specific/windows/cygwin-setup/default.nix`,
+  `pkgs/development/ruby-modules/bundled-common/default.nix`,
+  `pkgs/development/libraries/opencv/4.x.nix`,
+  `pkgs/development/libraries/glibc/common.nix`,
+  `pkgs/build-support/go/package.nix`,
+  `pkgs/applications/science/math/wolfram-engine/l10ns.nix`,
+  `pkgs/applications/science/math/mathematica/versions.nix`,
+  `pkgs/applications/office/libreoffice/default.nix`
+  - You guessed it
+- `pkgs/applications/editors/vscode/extensions/default.nix`
+  - Passed `flip extends` into a `fold` again. Maybe `extends` has its arguments the wrong way in the first place?
+- `pkgs/build-support/coq/default.nix`
+  - `flip remove` passed to `foldl`. So maybe it's a `foldl` problem instead?
+- `nixos/doc/manual/release-notes/rl-1909.section.md`
+  - Mentions that there is now `lib.forEach` as preferred alternative to `flip map`
+
+## Observations
+
+- Almost all pipe operations happen around some kind of data processing using library functions.
+  - Simple `mkDerivation` packages do this the least, especially the many small packages have no need. In larger packages, there occasionally are some relevant data manipulations.
+  - There is a lot of helper code around package collections, generic packages (packages with many different variants around a common base), and build support. It frequently uses data processing which may benefit from piping. However this does not really show that much in the tests above, because those build-support files are drowned in the vast majority of small and simple packages.
+  - Modules contain mostly pretty simple options declarations, however the logic in the let binding at the top and the configuration-generating bit at the bottom regularly does some more involved data processing. Especially when submodules are involved.
+  - Unsurprisingly, `lib` code has the most potential for using pipe operators.
+- This means that new users who mostly do simple packaging tasks are unlikely to come into contact with those operators or even need them. However, they provide some significant code style benefits for the experienced users which maintain the underlying infrastructure.
+- There are usually four ways to transform a nested function call into a pipeline. Two options for the directions times whether or not the last/first argument should be a separate pipeline step or not.
+  - This may seem abundant, but every function call is different in how its arguments actually look like. Having these options allows programmers to pick the one which has the best reading flow.
+- Currently, there are a couple of workarounds for Nix' lack of function composition to reduce parentheses and nesting:
+  - Using `let` bindings with an attribute for each major step. This has the disadvantage of quickly getting mixed into *actual* let-binding attributes, with no scope separation between parts of the pipe which are used only once and those who are relevant for the `in`. Furthermore, every part must be given a distinct name, and attributes are recursive by default which may lead to accidents. Finally, the examples I've seen so far used some pretty ~~unreadable~~ creative formatting to keep the let bindings reasonably compact.
+  - Using `flip` to move the longest argument to the end. This especially looks weird with functions with more than two arguments, since it then requires to use parentheses around some of them. Arguably, a `flip` call like this is harder to read for beginners than `|>`.
+  - Creating combined helper functions like `concatMapStringsSep` for very common combinations of function calls.
+- One could try to add more workarounds like these to remove the need for pipe operators. For example a `flip23`, or even dedicated variants of common library functions that have the longest argument last. Also, use `pipe` more.
+  - Just to be clear, I don't recommend this at all, but we *could*.
+
+## Conclusion
+
+- The introduction of pipe operators would be mostly benefitial to advanced users, while not significantly increasing the learning curve of the language for beginners.
+- Having both operator directions allow more expressivity, although in many cases it doesn't matter that much, therefore only one of them would be fine too.
+- Most current uses of `flip` can be removed and replaced with pipes.
diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
index b3e362533a09..90d554f77d70 100644
--- a/nixos/modules/services/misc/autosuspend.nix
+++ b/nixos/modules/services/misc/autosuspend.nix
@@ -10,11 +10,11 @@ let
 
   checks =
     mapAttrs'
-      (n: v: nameValuePair "check.${n}" (filterAttrs (_: v: v != null) v))
+      (n: v: v |> filterAttrs (_: v: v != null) |> nameValuePair "check.${n}")
       cfg.checks;
   wakeups =
     mapAttrs'
-      (n: v: nameValuePair "wakeup.${n}" (filterAttrs (_: v: v != null) v))
+      (n: v: nameValuePair "wakeup.${n}" <| filterAttrs (_: v: v != null) v)
       cfg.wakeups;
 
   # Whether the given check is enabled
@@ -207,7 +207,7 @@ in
       documentation = [ "https://autosuspend.readthedocs.io/en/latest/systemd_integration.html" ];
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      path = flatten (attrValues (filterAttrs (n: _: hasCheck n) dependenciesForChecks));
+      path = dependenciesForChecks |> filterAttrs (n: _: hasCheck n) |> attrValues |> flatten;
       serviceConfig = {
         ExecStart = ''${autosuspend}/bin/autosuspend -l ${autosuspend}/etc/autosuspend-logging.conf -c ${autosuspend-conf} daemon'';
       };
diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 4199e7713304..2082b7f35f04 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -28,7 +28,7 @@ let
 
   manage =
     let
-      setupEnv = lib.concatStringsSep "\n" (mapAttrsToList (name: val: "export ${name}=\"${val}\"") env);
+      setupEnv = env |> mapAttrsToList (name: val: "export ${name}=\"${val}\"") |> lib.concatStringsSep "\n";
     in
     pkgs.writeShellScript "manage" ''
       ${setupEnv}
diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index adffadf3fc47..1b92a9af5e3f 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -6,7 +6,7 @@ let
   cfg = config.services.grafana;
   opt = options.services.grafana;
   provisioningSettingsFormat = pkgs.formats.yaml {};
-  declarativePlugins = pkgs.linkFarm "grafana-plugins" (builtins.map (pkg: { name = pkg.pname; path = pkg; }) cfg.declarativePlugins);
+  declarativePlugins = cfg.declarativePlugins |> builtins.map (pkg: { name = pkg.pname; path = pkg; }) |> pkgs.linkFarm "grafana-plugins";
   useMysql = cfg.settings.database.type == "mysql";
   usePostgresql = cfg.settings.database.type == "postgres";
 
diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
index ef695a7f49fa..6c84c67402ec 100644
--- a/nixos/modules/services/networking/3proxy.nix
+++ b/nixos/modules/services/networking/3proxy.nix
@@ -332,13 +332,13 @@ in {
         ''users $"${cfg.usersFile}"''
       }
 
-      ${concatMapStringsSep "\n" (service: ''
+      ${cfg.services |> concatMapStringsSep "\n" (service: ''
         auth ${concatStringsSep " " service.auth}
 
         ${optionalString (cfg.denyPrivate)
         "deny * * ${optionalList cfg.privateRanges}"}
 
-        ${concatMapStringsSep "\n" (acl:
+        ${service.acl |> concatMapStringsSep "\n" (acl:
           "${acl.rule} ${
             concatMapStringsSep " " optionalList [
               acl.users
@@ -346,7 +346,7 @@ in {
               acl.targets
               acl.targetPorts
             ]
-          }") service.acl}
+          }")}
 
         maxconn ${toString service.maxConnections}
 
@@ -360,7 +360,7 @@ in {
         }
 
         flush
-      '') cfg.services}
+      '')}
       ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
     '');
     systemd.services."3proxy" = {
diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index e8bbf1d04032..39ebb4f6e1ff 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.boot.initrd.network;
 
-  dhcpInterfaces = lib.attrNames (lib.filterAttrs (iface: v: v.useDHCP == true) (config.networking.interfaces or {}));
+  dhcpInterfaces = config.networking.interfaces or {} |> lib.filterAttrs (iface: v: v.useDHCP == true) |> lib.attrNames;
   doDhcp = config.networking.useDHCP || dhcpInterfaces != [];
   dhcpIfShellExpr = if config.networking.useDHCP
                       then "$(ls /sys/class/net/ | grep -v ^lo$)"
diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
index fb8e92f23306..0082b3f76596 100644
--- a/pkgs/os-specific/linux/device-tree/default.nix
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -17,7 +17,7 @@ with lib; {
         # skip files without `compatible` string
         test -z "$dtbCompat" && continue
 
-        ${flip (concatMapStringsSep "\n") overlays (o: ''
+        ${overlays |> concatMapStringsSep "\n" (o: ''
         overlayCompat="$(fdtget -t s "${o.dtboFile}" / compatible)"
 
         # skip incompatible and non-matching overlays
