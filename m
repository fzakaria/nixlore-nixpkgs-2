From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 06:04:15 +0000
Message-ID: <245322.patch.9bf0eac7ba23@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322/commits/9bf0eac7ba2326740e9bc51468a6c4ca79ec4c04
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds `stdenv.isAvailable pkg`, which checks `meta`
availability not only for the hostPlatform, but also for the
`buildPlatform` and `targetPlatform` using
`lib.meta.checkAvailability`.

Our current meta.{platforms,badPlatforms} scheme isn't capable of
expressing constraints that apply to anything other than the
hostPlatform.  For example:

- LLVM can't be used with targetPlatform.isMips64n32, but GCC can

The clumsy way of working around this is to have `buildRustPackage`
inject `meta.badPlatforms` values into the packages it creates, but
that covers only Rust (not other LLVM-based compilers) and only
those which use `buildRustPackage`.  Really, it's the wrong layer at
which to express these things.

This commit adds `meta.availability.{build,host,target}.{bad,only}`
which are computed automatically based on a package's dependencies.

This is done in a backwards-compatible way for the hostPlatform:
`meta.availability.host` will incorporate
`meta.{platforms,badPlatforms}` from both the package as well as all
of its `buildInputs`.  The constraints are cumulative, so deep
recursion (like checkMetaRecursively) is not needed; each package's
`meta.availability` only needs to look at that package's immediate
inputs.

This commit also causes check-meta.nix to utilize the information in
meta.badBuildPlatforms and meta.badTargetPlatforms.

In particular, the following test commands now behave correctly:

  # XFAIL: golang can't build *on* MIPS, but it can cross compile to it
  nix-instantiate . -A pkgsCross.mipsel-linux-gnu.go

  # SUCCESS: golang can't build *on* MIPS, but it can cross compile to it
  nix-instantiate . -A pkgsCross.mipsel-linux-gnu.dnscrypt-proxy2

  # XFAIL: golang can't target Mips64n32
  nix-instantiate . -A pkgsCross.mips64el-linux-gnuabin32.dnscrypt-proxy2

  # XFAIL: rust can't target Mips64n32
  nix-instantiate . -A pkgsCross.mips64el-linux-gnuabin32.tiny
---
 lib/meta.nix                            |  26 +++-
 pkgs/stdenv/generic/check-meta.nix      | 163 +++++++++++++++++++++++-
 pkgs/stdenv/generic/default.nix         |   6 +
 pkgs/stdenv/generic/make-derivation.nix |   6 +-
 4 files changed, 193 insertions(+), 8 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 5fd55c4e90d6..46f101db1e17 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -100,10 +100,32 @@ rec {
           platform, or `meta.platforms` is not present.
 
        2. None of `meta.badPlatforms` pattern matches the given platform.
+
+     Note that because only one platform is provided (rather than
+     build, host, and target platforms) this check is imprecise.
+     You should use `stdenv.isAvailable pkg` instead.
   */
   availableOn = platform: pkg:
-    ((!pkg?meta.platforms) || lib.any (platformMatch platform) pkg.meta.platforms) &&
-    lib.all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);
+    checkAvailability platform (pkg.meta.availability.host or { bad = []; only = []; })
+  ;
+
+  /* Check a platform against an availability.
+
+     An availability is an attrset with two attributes:
+     - `bad`:  a list          of platform patterns accepted by platformMatch
+     - `only`: a list of lists of platform patterns accepted by platformMatch
+
+     To match the availability, both of the following must be true:
+     - The platform must not match any element of `bad`
+     - For each sublist of `only`, the platform must match at least one element of the sublist.
+  */
+  checkAvailability = platform: availability:
+    # Must not match any of availability.bad
+    !(lib.any                    (elem: platformMatch platform elem)          (availability.bad or []))
+
+    # For all sublists of availability.only, must match at least one sublist element
+    && lib.all (sublist: lib.any (elem: platformMatch platform elem) sublist) (availability.only or [])
+  ;
 
   /* Get the corresponding attribute in lib.licenses
      from the SPDX ID.
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63fd00d266e4..84c5c32cc0bb 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -1,7 +1,7 @@
 # Checks derivation meta and attrs for problems (like brokenness,
 # licenses, etc).
 
-{ lib, config, hostPlatform }:
+{ lib, config, hostPlatform, buildPlatform, targetPlatform }:
 
 let
   # If we're in hydra, we can dispense with the more verbose error
@@ -58,7 +58,23 @@ let
   isMarkedBroken = attrs: attrs.meta.broken or false;
 
   hasUnsupportedPlatform =
-    pkg: !(lib.meta.availableOn hostPlatform pkg);
+    attrs:
+    let
+      inherit (lib.meta) checkAvailability;
+      checkBuildPlatform = checkAvailability buildPlatform {
+        bad = attrs.meta.badBuildPlatforms or [];
+      };
+      checkHostPlatform = checkAvailability hostPlatform {
+        bad = (attrs.meta.badPlatforms or []) ++ (attrs.meta.badHostPlatforms or []);
+        only = lib.optionals (attrs?meta.platforms) [ attrs.meta.platforms ];
+      };
+      checkTargetPlatform = checkAvailability targetPlatform {
+        bad = attrs.meta.badTargetPlatforms or [];
+      };
+      checkBuildExecutesHost =
+        (attrs.meta.requiresBuildCanExecuteHost or false) ->
+        buildPlatform.canExecute hostPlatform;
+    in !(checkBuildPlatform && checkHostPlatform && checkTargetPlatform && checkBuildExecutesHost);
 
   isMarkedInsecure = attrs: (attrs.meta.knownVulnerabilities or []) != [];
 
@@ -303,13 +319,24 @@ let
     executables = listOf str;
     outputsToInstall = listOf str;
     position = str;
-    available = unspecified;
     isBuildPythonPackage = platforms;
     schedulingPriority = int;
     isFcitxEngine = bool;
     isIbusEngine = bool;
     isGutenprint = bool;
     badPlatforms = platforms;
+    badHostPlatforms = platforms;  # alias for badPlatforms
+    badBuildPlatforms = platforms;
+    badTargetPlatforms = platforms;
+    requiresBuildCanExecuteHost = bool;
+
+    # automatically generated in check-meta
+    available = unspecified;
+    availability = unspecified;
+    #availability.build.bad = platforms;
+    #availability.host.bad = platforms;
+    #availability.host.only = listOf platforms;
+    #availability.target.bad = platforms;
   };
 
   checkMetaAttr = k: v:
@@ -398,7 +425,14 @@ let
   # Example:
   #   meta = checkMeta.commonMeta { inherit validity attrs pos references; };
   #   validity = checkMeta.assertValidity { inherit meta attrs; };
-  commonMeta = { validity, attrs, pos ? null, references ? [ ] }:
+  commonMeta =
+    { validity
+    , attrs
+    , pos ? null
+    , references ? [ ]
+    , referencesOnBuild ? [ ]
+    , referencesOnHost ? [ ]
+    }:
     let
       outputs = attrs.outputs or [ "out" ];
     in
@@ -437,6 +471,50 @@ let
       && (if config.checkMetaRecursively or false
       then lib.all (d: d.meta.available or true) references
       else true);
+    } // {
+
+      # Each attrset meta.{build,host,target} is an availability
+      # (see lib.meta.checkAvailability for specification) which
+      # must match against the {buildPlatform, hostPlatform,
+      # targetPlatform}.  If any of these does not match, then the
+      # derivation is guaranteed not to build and therefore should
+      # not even be attempted.
+      #
+      availability = let meta = attrs.meta or {}; in {
+        build = {
+          bad = lexicographicUniques (
+            (map (pkg: pkg.meta.availability.host.bad or []) referencesOnBuild) ++
+            (map (pkg: pkg.meta.availability.build.bad or []) referencesOnHost) ++
+            [ (meta.badBuildPlatforms or []) ]
+          );
+        };
+        host = {
+          bad = lexicographicUniques (
+            (map (pkg: pkg.meta.availability.target.bad or []) referencesOnBuild) ++
+            (map (pkg: pkg.meta.availability.host.bad or []) referencesOnHost) ++
+            [ (meta.badPlatforms or []) ]
+          );
+
+          # "host.only" is needed to represent the (deprecated,
+          # legacy) meta.platforms attribute, which should be
+          # avoided in favor of meta.hydraPlatforms and
+          # meta.badPlatforms, since in order to set meta.platforms
+          # correctly you need to be able to see into the future and
+          # know what platforms nixpkgs might someday support.
+          # There are no build.only or target.only attrsets because
+          # we (thankfully) don't have meta.platforms equivalents
+          # for those.
+          only = (
+            (lib.optionals (meta?platforms && meta.platforms != lib.platforms.all) [ meta.platforms ])
+          );
+        };
+        target = {
+          bad = lexicographicUniques (
+            (map (pkg: pkg.meta.availability.target.bad or []) referencesOnHost) ++
+            [ (meta.badTargetPlatforms or []) ]
+          );
+        };
+      };
     };
 
   assertValidity = { meta, attrs }: let
@@ -453,4 +531,81 @@ let
 
   };
 
+  # O(n log n)
+  # TODO(amjoseph@): possibly move to /lib/
+  lexicographicUniques = lists: lib.pipe lists [
+    builtins.concatLists                               # O(n)
+    (map (x: assert (lib.isAttrs x || lib.isString x); x))
+    (lib.sort (x: y: lexicographicCompare x y < 0))    # O(n log n)
+    sortedUnique                                       # O(n)
+  ];
+
+  # Given a list which is sorted according to some `==`-respecting
+  # comparison function (i.e. equal elements are already adjacent),
+  # return a new list with duplicate elements removed.  O(n).
+  # TODO(amjoseph@): possibly move to /lib/
+  sortedUnique =
+    list:
+    let elemAt = builtins.elemAt list;
+    in if lib.length list <= 1
+       then list # fast path
+       else lib.pipe list [
+         builtins.length
+
+         (builtins.genList
+           (idx:
+             if idx==0 then 0 else
+               if (elemAt (idx - 1)) == (elemAt idx)
+               then -1
+               else idx))
+
+         (lib.filter (idx: idx!=-1))
+         (map (idx: elemAt idx))
+       ];
+
+  # Comparison function; bools<ints<strings<attrs and attrsets are
+  # compared lexicographically.  All leaf attrvalues must be strings
+  # or booleans (this requirement may be weakened in the future).
+  # TODO(amjoseph@): possibly move to /lib/
+  lexicographicCompare =
+    let
+      inherit (lib) isBool isInt isAttrs isString compareLists;
+      compareInts = lib.compare;
+      compareStrings =
+        x: y: if x==y then 0   # fast path (pointer equality)
+              else if x<y then -1
+              else 1;
+      compareBools =
+        x: y: if x==y then 0
+              else if y then -1
+              else 1;
+    in
+    x: y:
+    if isAttrs x
+    then if isString y then 1
+         else if isBool y then 1
+         else if isInt y then 1
+         else if !(isAttrs y) then throw "invalid type: ${builtins.toJSON y}"
+         else compareLists
+           (namex: namey:
+             if namex == namey
+             then lexicographicCompare x.${namex} y.${namey}
+             else if namex < namey then -1
+             else 1)
+           (builtins.attrNames x)
+           (builtins.attrNames y)
+    else if isAttrs y then -1
+    else if isString x then
+      if isString y then compareStrings x y
+      else if isInt y || isBool y then 1
+      else throw "lexicographicCompare: invalid type: ${builtins.toJSON y}"
+    else if isInt x then
+      if isInt y then compareInts x y
+      else if isBool y then 1
+      else throw "lexicographicCompare: invalid type: ${builtins.toJSON y}"
+    else if isBool x then
+      if isBool y then compareBools x y
+      else throw "lexicographicCompare: invalid type: ${builtins.toJSON y}"
+    else throw "lexicographicCompare: invalid type: ${builtins.toJSON x}";
+
 in { inherit assertValidity commonMeta; }
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index cf194be92bd7..b1b9538f1fda 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -164,6 +164,12 @@ let
 
       inherit cc hasCC;
 
+      isAvailable = pkg:
+        lib.meta.checkAvailability buildPlatform  pkg.meta.availability.build &&
+        lib.meta.checkAvailability hostPlatform   pkg.meta.availability.host &&
+        lib.meta.checkAvailability targetPlatform pkg.meta.availability.target &&
+        (pkg.meta.checkBuildExecutesHost or false) -> buildPlatform.canExecute hostPlatform;
+
       # Convenience for doing some very basic shell syntax checking by parsing a script
       # without running any commands. Because this will also skip `shopt -s extglob`
       # commands and extglob affects the Bash parser, we enable extglob always.
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 0799ca685f50..191c55f83f87 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -7,7 +7,7 @@ let
     inherit lib config;
     # Nix itself uses the `system` field of a derivation to decide where
     # to build it. This is a bit confusing for cross compilation.
-    inherit (stdenv) hostPlatform;
+    inherit (stdenv) hostPlatform buildPlatform targetPlatform;
   };
 
   # Based off lib.makeExtensible, with modifications:
@@ -232,6 +232,8 @@ else let
 
   outputs = outputs';
 
+  referencesOnBuild = nativeBuildInputs ++ propagatedNativeBuildInputs;
+  referencesOnHost = buildInputs ++ propagatedBuildInputs;
   references = nativeBuildInputs ++ buildInputs
             ++ propagatedNativeBuildInputs ++ propagatedBuildInputs;
 
@@ -473,7 +475,7 @@ else let
         lib.mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
     };
 
-  meta = checkMeta.commonMeta { inherit validity attrs pos references; };
+  meta = checkMeta.commonMeta { inherit validity attrs pos references referencesOnBuild referencesOnHost; };
   validity = checkMeta.assertValidity { inherit meta attrs; };
 
   checkedEnv =
