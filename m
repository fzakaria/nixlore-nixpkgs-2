From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages: etc
Date: Thu, 18 Mar 2021 00:30:25 +0000
Message-ID: <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
In-Reply-To: <116690@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690/commits/8487cdff99edfc2142a3f67f6b9796813f688fdf
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many backward compatible changes
- additional format "owner@repo:branch" to fetch sources in meta-fetcher
- new argument `origin` to `coq` and `mkCoqDerivation` in order to
  replace the current input `version attribute, so that ultimately
  the input and output `version` coincide. To preserve backward compatibility
  we still allow to use `version` instead of `origin` but we send a warning
  if the input and output versions differ. (This might be turned into an
  error in the future).
  + Refactored `coqPackages` to pass it to every derivation,
- `mkCoqDerivation` can now take a function instead of an attribute set,
  the argument is a previous iteration of the arguments that `mkCoqDerivation`
  pass to `mkDerivation`, mostly to get the computed version.
  + simplified derivation of `mathcomp-analysis` thanks to this.

All changes are duely documented
---
 doc/languages-frameworks/coq.section.md       |  28 ++-
 .../science/logic/coq/default.nix             |  31 +--
 pkgs/build-support/coq/default.nix            | 200 +++++++++---------
 pkgs/build-support/coq/meta-fetch/default.nix | 116 ++++++----
 .../coq-modules/Cheerios/default.nix          |   4 +-
 .../development/coq-modules/CoLoR/default.nix |   4 +-
 pkgs/development/coq-modules/HoTT/default.nix |   4 +-
 .../development/coq-modules/ITree/default.nix |   5 +-
 .../coq-modules/InfSeqExt/default.nix         |   4 +-
 .../coq-modules/StructTact/default.nix        |   4 +-
 pkgs/development/coq-modules/VST/default.nix  |   4 +-
 .../coq-modules/Velisarios/default.nix        |   4 +-
 .../development/coq-modules/Verdi/default.nix |   4 +-
 .../coq-modules/autosubst/default.nix         |  11 +-
 .../coq-modules/bignums/default.nix           |   4 +-
 .../coq-modules/category-theory/default.nix   |   4 +-
 .../coq-modules/contribs/default.nix          |   4 +-
 .../coq-modules/coq-bits/default.nix          |   4 +-
 .../coq-modules/coq-elpi/default.nix          |   4 +-
 .../coq-modules/coq-ext-lib/default.nix       |   4 +-
 .../coq-modules/coq-haskell/default.nix       |   4 +-
 .../coq-modules/coqeal/default.nix            |   4 +-
 .../coq-modules/coqhammer/default.nix         |   4 +-
 .../coq-modules/coqprime/default.nix          |   4 +-
 .../coq-modules/coqtail-math/default.nix      |   4 +-
 .../coq-modules/coquelicot/default.nix        |   4 +-
 pkgs/development/coq-modules/corn/default.nix |   4 +-
 .../coq-modules/dpdgraph/default.nix          |   4 +-
 .../coq-modules/equations/default.nix         |   4 +-
 pkgs/development/coq-modules/fiat/HEAD.nix    |   4 +-
 .../development/coq-modules/flocq/default.nix |   4 +-
 .../coq-modules/fourcolor/default.nix         |   4 +-
 .../coq-modules/gappalib/default.nix          |   4 +-
 .../coq-modules/goedel/default.nix            |   4 +-
 pkgs/development/coq-modules/heq/default.nix  |   4 +-
 .../coq-modules/hierarchy-builder/default.nix |   4 +-
 .../coq-modules/hydra-battles/default.nix     |   4 +-
 .../coq-modules/interval/default.nix          |   5 +-
 pkgs/development/coq-modules/iris/default.nix |   6 +-
 .../development/coq-modules/ltac2/default.nix |   4 +-
 .../coq-modules/math-classes/default.nix      |   4 +-
 .../coq-modules/mathcomp-abel/default.nix     |   4 +-
 .../coq-modules/mathcomp-analysis/default.nix |  19 +-
 .../mathcomp-bigenough/default.nix            |   4 +-
 .../coq-modules/mathcomp-finmap/default.nix   |   4 +-
 .../mathcomp-real-closed/default.nix          |   4 +-
 .../coq-modules/mathcomp-zify/default.nix     |   4 +-
 .../coq-modules/mathcomp/default.nix          |   4 +-
 .../coq-modules/metalib/default.nix           |   4 +-
 .../coq-modules/multinomials/default.nix      |   4 +-
 .../coq-modules/odd-order/default.nix         |   4 +-
 pkgs/development/coq-modules/paco/default.nix |   4 +-
 .../coq-modules/paramcoq/default.nix          |   4 +-
 .../coq-modules/pocklington/default.nix       |   4 +-
 .../coq-modules/simple-io/default.nix         |   4 +-
 .../development/coq-modules/stdpp/default.nix |   4 +-
 pkgs/development/coq-modules/tlc/default.nix  |   4 +-
 .../ocaml-modules/elpi/default.nix            |   8 +-
 pkgs/top-level/coq-packages.nix               |   4 +-
 59 files changed, 335 insertions(+), 290 deletions(-)

diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
index 0674c5a4702e..c2065fafe8bd 100644
--- a/doc/languages-frameworks/coq.section.md
+++ b/doc/languages-frameworks/coq.section.md
@@ -4,7 +4,7 @@
 
 The Coq derivation is overridable through the `coq.override overrides`, where overrides is an attribute set which contains the arguments to override. We recommend overriding either of the following
 
-* `version` (optional, defaults to the latest version of Coq selected for nixpkgs, see `pkgs/top-level/coq-packages` to witness this choice), which follows the conventions explained in the `coqPackages` section below,
+* `origin` and `version` (optional, defaults to the latest version of Coq selected for nixpkgs, see `pkgs/top-level/coq-packages` to witness this choice), which follows the conventions explained in the `coqPackages` section below,
 * `customOCamlPackage` (optional, defaults to `null`, which lets Coq choose a version automatically), which can be set to any of the ocaml packages attribute of `ocaml-ng` (such as `ocaml-ng.ocamlPackages_4_10` which is the default for Coq 8.11 for example).
 * `coq-version` (optional, defaults to the short version e.g. "8.10"), is a version number of the form "x.y" that indicates which Coq's version build behavior to mimic when using a source which is not a release. E.g. `coq.override { version = "d370a9d1328a4e1cdb9d02ee032f605a9d94ec7a"; coq-version = "8.10"; }`.
 
@@ -13,14 +13,18 @@ The Coq derivation is overridable through the `coq.override overrides`, where ov
 The recommended way of defining a derivation for a Coq library, is to use the `coqPackages.mkCoqDerivation` function, which is essentially a specialization of `mkDerivation` taking into account most of the specifics of Coq libraries. The following attributes are supported:
 
 * `pname` (required) is the name of the package,
-* `version` (optional, defaults to `null`), is the version to fetch and build,
-  this attribute is interpreted in several ways depending on its type and pattern:
+* `origin` (optional, defaults to `null`), is the version to fetch and build, this attribute is interpreted in several ways depending on its type and pattern:
   * if it is a known released version string, i.e. from the `release` attribute below, the according release is picked, and the `version` attribute of the resulting derivation is set to this release string,
   * if it is a majorMinor `"x.y"` prefix of a known released version (as defined above), then the latest `"x.y.z"` known released version is selected (for the ordering given by `versionAtLeast`),
-  * if it is a path or a string representing an absolute path (i.e. starting with `"/"`), the provided path is selected as a source, and the `version` attribute of the resulting derivation is set to `"dev"`,
-  * if it is a string of the form `owner:branch` then it tries to download the `branch` of owner `owner` for a project of the same name using the same vcs, and the `version` attribute of the resulting derivation is set to `"dev"`, additionally if the owner is not provided (i.e. if the `owner:` prefix is missing), it defaults to the original owner of the package (see below),
-  * if it is a string of the form `"#N"`, and the domain is github, then it tries to download the current head of the pull request `#N` from github,
-* `defaultVersion` (optional). Coq libraries may be compatible with some specific versions of Coq only. The `defaultVersion` attribute is used when no `version` is provided (or if `version = null`) to select the version of the library to use by default, depending on the context. This selection will mainly depend on a `coq` version number but also possibly on other packages versions (e.g. `mathcomp`). If its value ends up to be `null`, the package is marked for removal in end-user `coqPackages` attribute set.
+  * if it is a path or a string representing an absolute path (i.e. starting with `"/"`), the provided path is selected as a source, and the `version` attribute of the resulting derivation is set to `"999"` (to ensure it is greater than any version, use `version` below if you want to change that),
+  * if it is a string of the form `branch`, `owner:branch` or `owner@repo:branch` then it tries to download the `branch` of owner `owner` for a project of the name `repo`, and the `version` attribute of the resulting derivation is set to `"999"` (to ensure it is greater than any version, use `version` below if you want to change that). If `owner` or `repo` is not provided (i.e. if the `owner:` or `owner@repo:` prefix is missing), it defaults to the original `owner` and the original `repo` of the package (see below),
+  * if it is a string of the form `"#N"`, and the domain is github, then it tries to download the current head of the pull request `#N` from github, and the `version` attribute of the resulting derivation is set to `"999"` (to ensure it is greater than any version, use `version` below if you want to change that),
+  * if `null` then `version` is used with the same semantics
+* `version` (optional, defaults to `null`),
+  * if `origin` is not `null`, it is used to set the final derivation `version`,
+  * if `origin` is `null`, it is used exactly in the same way as `origin`, for backward compatibility reasons. This is discouraged and you will get a warning, unless the provided `version` matches exactly the computed one, which happens only when using a specific release,
+  * if both `origin` and `version` are null, then `defaultVersion` is used.
+* `defaultVersion` (optional): Coq libraries may be compatible with some specific versions of Coq only. The `defaultVersion` attribute is used when no `version` or `origin` is provided (or if `version = origin = null`) to select the version of the library to use by default, depending on the context. This selection will mainly depend on a `coq` version number but also possibly on other packages versions (e.g. `mathcomp`). If its value ends up to be `null`, the package is marked for removal in end-user `coqPackages` attribute set.
 * `release` (optional, defaults to `{}`), lists all the known releases of the library and for each of them provides an attribute set with at least a `sha256` attribute (you may put the empty string `""` in order to automatically insert a fake sha256, this will trigger an error which will allow you to find the correct sha256), each attribute set of the list of releases also takes optional overloading arguments for the fetcher as below (i.e.`domain`, `owner`, `repo`, `rev` assuming the default fetcher is used) and optional overrides for the result of the fetcher (i.e. `version` and `src`).
 * `fetcher` (optional, defaults to a generic fetching mechanism supporting github or gitlab based infrastructures), is a function that takes at least an `owner`, a `repo`, a `rev`, and a `sha256` and returns an attribute set with a `version` and `src`.
 * `repo` (optional, defaults to the value of `pname`),
@@ -41,10 +45,18 @@ The recommended way of defining a derivation for a Coq library, is to use the `c
 
 It also takes other standard `mkDerivation` attributes, they are added as such, except for `meta` which extends an automatically computed `meta` (where the `platform` is the same as `coq` and the homepage is automatically computed).
 
+The builder `mkCoqDerivation` can also by applied to a function taking an attribute set and returning one. The main reason for using this feature is to get the version number as computed by `mkCoqDerivation`, as in:
+```
+cat $(nix-build -E 'with import ./. {}; coqPackages.mkCoqDerivation (computed: {
+  pname = "test"; src = mktemp; defaultVersion = "1.0";
+  VERSION = computed.version; installPhase = "echo $VERSION > $out";})')
+```
+will return `999`. This does a fixpoint computation, so do not use an attribute of `computed` in order to alter the outcome of the same attribute or you will get an infinite recursion.  For a concrete example see `coqPackage.mathcomp-analysis`.
+
 Here is a simple package example. It is a pure Coq library, thus it depends on Coq. It builds on the Mathematical Components library, thus it also takes some `mathcomp` derivations as `extraBuildInputs`.
 
 ```nix
-{ lib, mkCoqDerivation, version ? null
+{ lib, mkCoqDerivation, version ? null, origin ? null
 , coq, mathcomp, mathcomp-finmap, mathcomp-bigenough }:
 with lib; mkCoqDerivation {
   /* namePrefix leads to e.g. `name = coq8.11-mathcomp1.11-multinomials-1.5.2` */
diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 9d6212fef112..3b3fdeea4477 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -11,10 +11,10 @@
 , buildIde ? true
 , glib, gnome, wrapGAppsHook
 , csdp ? null
-, version, coq-version ? null,
+, version ? null, origin ? null, coq-version ? null,
 }@args:
-let lib' = lib; in
-let lib = import ../../../../build-support/coq/extra-lib.nix {lib = lib';}; in
+let lib = import ../../../../build-support/coq/extra-lib.nix
+  {inherit (args) lib;}; in
 with builtins; with lib;
 let
   release = {
@@ -48,17 +48,18 @@ let
   releaseRev = v: "V${v}";
   fetched = import ../../../../build-support/coq/meta-fetch/default.nix
     { inherit lib stdenv fetchzip; }
-    { inherit release releaseRev; location = { owner = "coq"; repo = "coq";}; }
-    args.version;
-  version = fetched.version;
-  coq-version = args.coq-version or (if version != "dev" then versions.majorMinor version else "dev");
-  versionAtLeast = v: (coq-version == "dev") || (lib.versionAtLeast coq-version v);
-  ideFlags = optionalString (buildIde && !versionAtLeast "8.10")
+    { inherit release releaseRev; combined = true;
+      location = { owner = "coq"; repo = "coq";}; }
+    { inherit origin version; pname = "coq"; };
+  coq-version = args.coq-version or (versions.majorMinor fetched.version);
+  coqAtLeast = lib.versionAtLeast coq-version;
+  ideFlags = optionalString (buildIde && !coqAtLeast "8.10")
     "-lablgtkdir ${ocamlPackages.lablgtk}/lib/ocaml/*/site-lib/lablgtk2 -coqide opt";
   csdpPatch = if csdp != null then ''
     substituteInPlace plugins/micromega/sos.ml --replace "; csdp" "; ${csdp}/bin/csdp"
     substituteInPlace plugins/micromega/coq_micromega.ml --replace "System.is_in_system_path \"csdp\"" "true"
   '' else "";
+  buildIde = args.buildIde or (!(stdenv.isDarwin && coqAtLeast "8.10"));
   ocamlPackages = if !isNull customOCamlPackages then customOCamlPackages
     else with versions; switch coq-version [
       { case = range "8.11" "8.13"; out = ocamlPackages_4_10; }
@@ -66,9 +67,9 @@ let
       { case = range "8.5" "8.6";   out = ocamlPackages_4_05; }
     ] ocamlPackages_4_10;
   ocamlBuildInputs = [ ocamlPackages.ocaml ocamlPackages.findlib ]
-    ++ optional (!versionAtLeast "8.10") ocamlPackages.camlp5
-    ++ optional (!versionAtLeast "8.13") ocamlPackages.num
-    ++ optional (versionAtLeast "8.13") ocamlPackages.zarith;
+    ++ optional (!coqAtLeast "8.10") ocamlPackages.camlp5
+    ++ optional (!coqAtLeast "8.13") ocamlPackages.num
+    ++ optional (coqAtLeast "8.13") ocamlPackages.zarith;
 self = stdenv.mkDerivation {
   pname = "coq";
   inherit (fetched) version src;
@@ -124,10 +125,10 @@ self = stdenv.mkDerivation {
     '';
   };
 
-  nativeBuildInputs = [ pkg-config ] ++ optional (!versionAtLeast "8.6") gnumake42;
+  nativeBuildInputs = [ pkg-config ] ++ optional (!coqAtLeast "8.6") gnumake42;
   buildInputs = [ ncurses ] ++ ocamlBuildInputs
     ++ optionals buildIde
-      (if versionAtLeast "8.10"
+      (if coqAtLeast "8.10"
        then [ ocamlPackages.lablgtk3-sourceview3 glib gnome.adwaita-icon-theme wrapGAppsHook ]
        else [ ocamlPackages.lablgtk ]);
 
@@ -150,7 +151,7 @@ self = stdenv.mkDerivation {
     addEnvHooks "$targetOffset" addCoqPath
   '';
 
-  preConfigure = if versionAtLeast "8.10" then ''
+  preConfigure = if coqAtLeast "8.10" then ''
     patchShebangs dev/tools/
   '' else ''
     configureFlagsArray=(
diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
index 03922303ee34..64ef6faa373b 100644
--- a/pkgs/build-support/coq/default.nix
+++ b/pkgs/build-support/coq/default.nix
@@ -4,106 +4,112 @@ with builtins; with lib;
 let
   isGitHubDomain = d: match "^github.*" d != null;
   isGitLabDomain = d: match "^gitlab.*" d != null;
-in
-{ pname,
-  version ? null,
-  fetcher ? null,
-  owner ? "coq-community",
-  domain ? "github.com",
-  repo ? pname,
-  defaultVersion ? null,
-  releaseRev ? (v: v),
-  displayVersion ? {},
-  release ? {},
-  extraBuildInputs ? [],
-  namePrefix ? [],
-  enableParallelBuilding ? true,
-  extraInstallFlags ? [],
-  setCOQBIN ? true,
-  mlPlugin ? false,
-  useMelquiondRemake ? null,
-  dropAttrs ? [],
-  keepAttrs ? [],
-  dropDerivationAttrs ? [],
-  useDune2ifVersion ? (x: false),
-  useDune2 ? false,
-  ...
-}@args:
-let
-  args-to-remove = foldl (flip remove) ([
-    "version" "fetcher" "repo" "owner" "domain" "releaseRev"
-    "displayVersion" "defaultVersion" "useMelquiondRemake"
-    "release" "extraBuildInputs" "extraPropagatedBuildInputs" "namePrefix"
-    "meta" "useDune2ifVersion" "useDune2"
-    "extraInstallFlags" "setCOQBIN" "mlPlugin"
-    "dropAttrs" "dropDerivationAttrs" "keepAttrs" ] ++ dropAttrs) keepAttrs;
-  fetch = import ../coq/meta-fetch/default.nix
-    { inherit lib stdenv fetchzip; } ({
-      inherit release releaseRev;
-      location = { inherit domain owner repo; };
-    } // optionalAttrs (args?fetcher) {inherit fetcher;});
-  fetched = fetch (if !isNull version then version else defaultVersion);
-  namePrefix = args.namePrefix or [ "coq" ];
-  display-pkg = n: sep: v:
-    let d = displayVersion.${n} or (if sep == "" then ".." else true); in
-    n + optionalString (v != "" && v != null) (switch d [
-      { case = true;       out = sep + v; }
-      { case = ".";        out = sep + versions.major v; }
-      { case = "..";       out = sep + versions.majorMinor v; }
-      { case = "...";      out = sep + versions.majorMinorPatch v; }
-      { case = isFunction; out = optionalString (d v != "") (sep + d v); }
-      { case = isString;   out = optionalString (d != "") (sep + d); }
-    ] "") + optionalString (v == null) "-broken";
-  append-version = p: n: p + display-pkg n "" coqPackages.${n}.version + "-";
-  prefix-name = foldl append-version "" namePrefix;
-  var-coqlib-install = (optionalString (versions.isGe "8.7" coq.coq-version) "COQMF_") + "COQLIB";
-  useDune2 = args.useDune2 or useDune2ifVersion fetched.version;
-in
+  mk =
+  { pname,
+    version ? null,
+    origin ? null,
+    fetcher ? null,
+    owner ? "coq-community",
+    domain ? "github.com",
+    repo ? pname,
+    defaultVersion ? null,
+    releaseRev ? (v: v),
+    displayVersion ? {},
+    release ? {},
+    extraBuildInputs ? [],
+    namePrefix ? [],
+    enableParallelBuilding ? true,
+    extraInstallFlags ? [],
+    setCOQBIN ? true,
+    mlPlugin ? false,
+    useMelquiondRemake ? null,
+    dropAttrs ? [],
+    keepAttrs ? [],
+    dropDerivationAttrs ? [],
+    useDune2ifVersion ? (x: false),
+    useDune2 ? false,
+    ...
+  }@args:
+  let
+    args-to-remove = foldl (flip remove) ([
+      "version" "origin" "fetcher" "repo" "owner" "domain" "releaseRev"
+      "displayVersion" "defaultVersion" "useMelquiondRemake"
+      "release" "extraBuildInputs" "extraPropagatedBuildInputs" "namePrefix"
+      "meta" "useDune2ifVersion" "useDune2"
+      "extraInstallFlags" "setCOQBIN" "mlPlugin"
+      "dropAttrs" "dropDerivationAttrs" "keepAttrs" ] ++ dropAttrs) keepAttrs;
+    fetched = import ../coq/meta-fetch/default.nix
+      { inherit lib stdenv fetchzip; }
+      ({ inherit release releaseRev; combined = true;
+         location = { inherit domain owner repo; };
+      } // optionalAttrs (args?fetcher) {inherit fetcher;})
+      { inherit pname origin version defaultVersion; };
+    namePrefix = args.namePrefix or [ "coq" ];
+    display-pkg = n: sep: v:
+      let d = displayVersion.${n} or (if sep == "" then ".." else true); in
+      n + optionalString (v != "" && v != null) (switch d [
+        { case = true;       out = sep + v; }
+        { case = ".";        out = sep + versions.major v; }
+        { case = "..";       out = sep + versions.majorMinor v; }
+        { case = "...";      out = sep + versions.majorMinorPatch v; }
+        { case = isFunction; out = optionalString (d v != "") (sep + d v); }
+        { case = isString;   out = optionalString (d != "") (sep + d); }
+      ] "") + optionalString (v == null) "-broken";
+    append-version = p: n: p + display-pkg n "" coqPackages.${n}.version + "-";
+    prefix-name = foldl append-version "" namePrefix;
+    var-coqlib-install = (optionalString (versions.isGe "8.7" coq.coq-version) "COQMF_") + "COQLIB";
+    useDune2 = args.useDune2 or useDune2ifVersion fetched.version;
+  in
 
-stdenv.mkDerivation (removeAttrs ({
+  flip removeAttrs dropDerivationAttrs ({
 
-  name = prefix-name + (display-pkg pname "-" fetched.version);
+    name = prefix-name + (display-pkg pname "-" fetched.version);
 
-  inherit (fetched) version src;
+    inherit (fetched) version src;
 
-  buildInputs = [ coq ]
-    ++ optionals mlPlugin coq.ocamlBuildInputs
-    ++ optionals useDune2 [coq.ocaml coq.ocamlPackages.dune_2]
-    ++ extraBuildInputs;
-  inherit enableParallelBuilding;
+    buildInputs = [ coq ]
+      ++ optionals mlPlugin coq.ocamlBuildInputs
+      ++ optionals useDune2 [coq.ocaml coq.ocamlPackages.dune_2]
+      ++ extraBuildInputs;
+    inherit enableParallelBuilding;
 
-  meta = ({ platforms = coq.meta.platforms; } //
-    (switch domain [{
-        case = pred.union isGitHubDomain isGitLabDomain;
-        out = { homepage = "https://${domain}/${owner}/${repo}"; };
-      }] {}) //
-    optionalAttrs (fetched.broken or false) { coqFilter = true; broken = true; }) //
-    (args.meta or {}) ;
+    meta = ({ platforms = coq.meta.platforms; } //
+      (switch domain [{
+          case = pred.union isGitHubDomain isGitLabDomain;
+          out = { homepage = "https://${domain}/${owner}/${repo}"; };
+        }] {}) //
+      optionalAttrs (fetched.broken or false) { coqFilter = true; broken = true; }) //
+      (args.meta or {}) ;
 
-}
-// (optionalAttrs setCOQBIN { COQBIN = "${coq}/bin/"; })
-// (optionalAttrs (!args?installPhase && !args?useMelquiondRemake) {
-  installFlags =
-    [ "${var-coqlib-install}=$(out)/lib/coq/${coq.coq-version}/" ] ++
-    optional (match ".*doc$" (args.installTargets or "") != null)
-      "DOCDIR=$(out)/share/coq/${coq.coq-version}/" ++
-    extraInstallFlags;
-})
-// (optionalAttrs useDune2 {
-  installPhase = ''
-    runHook preInstall
-    dune install --prefix=$out
-    mv $out/lib/coq $out/lib/TEMPORARY
-    mkdir $out/lib/coq/
-    mv $out/lib/TEMPORARY $out/lib/coq/${coq.coq-version}
-    runHook postInstall
-  '';
-})
-// (optionalAttrs (args?useMelquiondRemake) rec {
-  COQUSERCONTRIB = "$out/lib/coq/${coq.coq-version}/user-contrib";
-  preConfigurePhases = "autoconf";
-  configureFlags = [ "--libdir=${COQUSERCONTRIB}/${useMelquiondRemake.logpath or ""}" ];
-  buildPhase = "./remake -j$NIX_BUILD_CORES";
-  installPhase = "./remake install";
-})
-// (removeAttrs args args-to-remove)) dropDerivationAttrs)
+  }
+  // (optionalAttrs setCOQBIN { COQBIN = "${coq}/bin/"; })
+  // (optionalAttrs (!args?installPhase && !args?useMelquiondRemake) {
+    installFlags =
+      [ "${var-coqlib-install}=$(out)/lib/coq/${coq.coq-version}/" ] ++
+      optional (match ".*doc$" (args.installTargets or "") != null)
+        "DOCDIR=$(out)/share/coq/${coq.coq-version}/" ++
+      extraInstallFlags;
+  })
+  // (optionalAttrs useDune2 {
+    installPhase = ''
+      runHook preInstall
+      dune install --prefix=$out
+      mv $out/lib/coq $out/lib/TEMPORARY
+      mkdir $out/lib/coq/
+      mv $out/lib/TEMPORARY $out/lib/coq/${coq.coq-version}
+      runHook postInstall
+    '';
+  })
+  // (optionalAttrs (args?useMelquiondRemake) rec {
+    COQUSERCONTRIB = "$out/lib/coq/${coq.coq-version}/user-contrib";
+    preConfigurePhases = "autoconf";
+    configureFlags = [ "--libdir=${COQUSERCONTRIB}/${useMelquiondRemake.logpath or ""}" ];
+    buildPhase = "./remake -j$NIX_BUILD_CORES";
+    installPhase = "./remake install";
+  })
+  // (removeAttrs args args-to-remove));
+in
+args: stdenv.mkDerivation (switch args [
+  { case = isFunction; out = fix (x: mk (args x)); }
+  { case = isAttrs;    out = mk args; }
+] (throw "mkCoqDerivation: unsupported argments (must be set or set -> set)"))
diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
index e7b15af4f06e..619c29b6016c 100644
--- a/pkgs/build-support/coq/meta-fetch/default.nix
+++ b/pkgs/build-support/coq/meta-fetch/default.nix
@@ -1,7 +1,6 @@
 { lib, stdenv, fetchzip }@args:
-let lib' = lib; in
-let lib = import ../extra-lib.nix {lib = lib';}; in
-with builtins; with lib;
+let lib' = import ../extra-lib.nix {inherit lib;}; in
+with builtins; with lib';
 let
   default-fetcher = {domain ? "github.com", owner ? "", repo, rev, name ? "source", sha256 ? null, ...}@args:
     let ext = if args?sha256 then "zip" else "tar.gz";
@@ -25,46 +24,73 @@ in
   location,
   release ? {},
   releaseRev ? (v: v),
+  combined ? false, # set combined to true return a meta-fetcher which
+                    # uses one of origin, version and defaultVersion
+                    # origin is used first, else version and otherwise defaultVersion
 }:
-let isVersion      = x: isString x && match "^/.*" x == null && release?${x};
-    shortVersion   = x: if (isString x && match "^/.*" x == null)
-      then findFirst (v: versions.majorMinor v == x) null
-        (sort versionAtLeast (attrNames release))
-      else null;
-    isShortVersion = x: shortVersion x != null;
-    isPathString   = x: isString x && match "^/.*" x != null && pathExists x; in
-arg:
-switch arg [
-  { case = isNull;       out = { version = "broken"; src = ""; broken = true; }; }
-  { case = isPathString; out = { version = "dev"; src = arg; }; }
-  { case = pred.union isVersion isShortVersion;
-    out = let v = if isVersion arg then arg else shortVersion arg; in
-      let
-        given-sha256 = release.${v}.sha256 or "";
-        sha256 = if given-sha256 == "" then lib.fakeSha256 else given-sha256;
-        rv = release.${v} // { inherit sha256; }; in
-      {
-        version = rv.version or v;
-        src = rv.src or fetcher (location // { rev = releaseRev v; } // rv);
-      };
-    }
-  { case = isString;
-    out = let
-        splitted  = filter isString (split ":" arg);
-        rev       = last splitted;
-        has-owner = length splitted > 1;
-        version   = "dev"; in {
-      inherit version;
-      src = fetcher (location // { inherit rev; } //
-        (optionalAttrs has-owner { owner = head splitted; }));
-    }; }
-  { case = isAttrs;
-    out = let
-    { version = arg.version or "dev";
-      src = (arg.fetcher or fetcher) (location // (arg.location or {}));
-    }; }
-  { case = isPath;
-    out = {
-      version = "dev" ;
-      src = builtins.path {path = arg; name = location.name or "source";}; }; }
-] (throw "not a valid source description")
+let
+  isVersion      = x: isString x && match "^/.*" x == null && release?${x};
+  shortVersion   = x: if (isString x && match "^/.*" x == null)
+                      then findFirst (v: versions.majorMinor v == x) null
+                             (sort versionAtLeast (attrNames release))
+                      else null;
+  isShortVersion = x: shortVersion x != null;
+  isPathString   = x: isString x && match "^/.*" x != null && pathExists x;
+  unNull = value: default: if !isNull value then value else default;
+
+  # it can be convenient to provide a combination of
+  # origin, version and defaultVersion
+  combine = {origin ? null, version ? null, defaultVersion ? null, pname ? ""}:
+    let fetched = fetch (unNull origin (unNull version defaultVersion)); in {
+      inherit (fetched) src;
+      version = switch-if [
+        { cond = !isNull origin && !isNull version; out = version; }
+        { cond =  isNull origin && !isNull version;
+          out = (if version == fetched.version || isNull version then (x: x) else
+            warn (optionalString (pname != "") "while building ${pname}" + ''
+              using `version` without `origin` is deprecated except for releases,
+              please use `origin` instead of `version`.
+            '')) fetched.version; }
+        ] fetched.version;
+    } // optionalAttrs (fetched.broken or false) { inherit (fetched) broken; };
+
+  # main function, with only one argument
+  fetch = origin: switch origin [
+    { case = isNull;       out = { version = "broken"; src = ""; broken = true; }; }
+    { case = isPathString; out = { version = "999"; src = origin; }; }
+    { case = pred.union isVersion isShortVersion;
+      out = let v = if isVersion origin then origin else shortVersion origin; in
+        let
+          given-sha256 = release.${v}.sha256 or "";
+          sha256 = if given-sha256 == "" then lib.fakeSha256 else given-sha256;
+          rv = release.${v} // { inherit sha256; }; in
+        {
+          version = rv.version or v;
+          src = rv.src or fetcher (location // { rev = releaseRev v; } // rv);
+        };
+      }
+    { case = isString;
+      out = let
+          # syntax: "[owner[/repo]:]rev" where brackets denote optionals
+          ownerRepo-rev = filter isString (split ":" origin);
+          owner-repo    = filter isString (split "/" (head ownerRepo-rev));
+          rev           = last ownerRepo-rev;
+          has-ownerRepo = length ownerRepo-rev > 1;
+          has-repo      = has-ownerRepo && length owner-repo > 1;
+          version       = "999"; in {
+        inherit version;
+        src = fetcher (location // { inherit rev; }
+          // (optionalAttrs has-ownerRepo { owner = head owner-repo; })
+          // (optionalAttrs has-repo      { repo  = last owner-repo; }));
+      }; }
+    { case = isAttrs;
+      out = let
+      { version = origin.version or "999";
+        src = (origin.fetcher or fetcher) (location // (origin.location or {}));
+      }; }
+    { case = isPath;
+      out = {
+        version = "999" ;
+        src = builtins.path {path = origin; name = location.name or "source";}; }; }
+  ] (throw "not a valid source description");
+in if combined then combine else fetch
diff --git a/pkgs/development/coq-modules/Cheerios/default.nix b/pkgs/development/coq-modules/Cheerios/default.nix
index 6c5216f0d018..32f27a9bc83d 100644
--- a/pkgs/development/coq-modules/Cheerios/default.nix
+++ b/pkgs/development/coq-modules/Cheerios/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, StructTact, version ? null }:
+{ lib, mkCoqDerivation, coq, StructTact, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname   = "cheerios";
   owner   = "uwplse";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.isGe "8.6" coq.coq-version then "20200201" else null;
   release."20200201".rev    = "9c7f66e57b91f706d70afa8ed99d64ed98ab367d";
   release."20200201".sha256 = "1h55s6lk47bk0lv5ralh81z55h799jbl9mhizmqwqzy57y8wqgs1";
diff --git a/pkgs/development/coq-modules/CoLoR/default.nix b/pkgs/development/coq-modules/CoLoR/default.nix
index 46738343431a..0fe495775118 100644
--- a/pkgs/development/coq-modules/CoLoR/default.nix
+++ b/pkgs/development/coq-modules/CoLoR/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, bignums, version ? null }:
+{ lib, mkCoqDerivation, coq, bignums, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "color";
   owner = "fblanqui";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     {case = range "8.12" "8.13"; out = "1.8.1"; }
     {case = range "8.10" "8.11"; out = "1.7.0"; }
diff --git a/pkgs/development/coq-modules/HoTT/default.nix b/pkgs/development/coq-modules/HoTT/default.nix
index 706943cf8d02..a582e10226dc 100644
--- a/pkgs/development/coq-modules/HoTT/default.nix
+++ b/pkgs/development/coq-modules/HoTT/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, autoconf, automake, coq, version ? null }:
+{ lib, mkCoqDerivation, autoconf, automake, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "HoTT";
   owner = "HoTT";
-  inherit version;
+  inherit version origin;
   defaultVersion = if coq.coq-version == "8.6" then "20170921" else null;
   release."20170921".rev    = "e3557740a699167e6adb1a65855509d55a392fa1";
   release."20170921".sha256 = "0zwfp8g62b50vmmbb2kmskj3v6w7qx1pbf43yw0hr7asdz2zbx5v";
diff --git a/pkgs/development/coq-modules/ITree/default.nix b/pkgs/development/coq-modules/ITree/default.nix
index 95174d9547ed..c01b3d1e65f0 100644
--- a/pkgs/development/coq-modules/ITree/default.nix
+++ b/pkgs/development/coq-modules/ITree/default.nix
@@ -1,9 +1,10 @@
-{ lib, mkCoqDerivation, coq, version ? null , paco, coq-ext-lib }:
+{ lib, mkCoqDerivation, coq, paco, coq-ext-lib
+  , version ? null, origin ? null}:
 
 with lib; mkCoqDerivation rec {
   pname = "InteractionTrees";
   owner = "DeepSpec";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = range "8.10" "8.13";  out = "4.0.0"; }
   ] null;
diff --git a/pkgs/development/coq-modules/InfSeqExt/default.nix b/pkgs/development/coq-modules/InfSeqExt/default.nix
index 8236705b58f2..5d2ebeb7d952 100644
--- a/pkgs/development/coq-modules/InfSeqExt/default.nix
+++ b/pkgs/development/coq-modules/InfSeqExt/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 mkCoqDerivation {
   pname = "InfSeqExt";
   owner = "DistributedComponents";
-  inherit version;
+  inherit version origin;
   defaultVersion = if lib.versions.isGe "8.5" coq.coq-version then "20200131" else null;
   release."20200131".rev    = "203d4c20211d6b17741f1fdca46dbc091f5e961a";
   release."20200131".sha256 = "0xylkdmb2dqnnqinf3pigz4mf4zmczcbpjnn59g5g76m7f2cqxl0";
diff --git a/pkgs/development/coq-modules/StructTact/default.nix b/pkgs/development/coq-modules/StructTact/default.nix
index 9770b9fb9c45..83fdff70710a 100644
--- a/pkgs/development/coq-modules/StructTact/default.nix
+++ b/pkgs/development/coq-modules/StructTact/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "StructTact";
   owner = "uwplse";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.isGe "8.5" coq.coq-version then "20181102" else null;
   release."20181102".rev =    "82a85b7ec07e71fa6b30cfc05f6a7bfb09ef2510";
   release."20181102".sha256 = "08zry20flgj7qq37xk32kzmg4fg6d4wi9m7pf9aph8fd3j2a0b5v";
diff --git a/pkgs/development/coq-modules/VST/default.nix b/pkgs/development/coq-modules/VST/default.nix
index ad5caec94921..d88cef0f5e50 100644
--- a/pkgs/development/coq-modules/VST/default.nix
+++ b/pkgs/development/coq-modules/VST/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, coq, compcert, version ? null }:
+{ lib, mkCoqDerivation, coq, compcert, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "coq${coq.coq-version}-VST";
@@ -6,7 +6,7 @@ with lib; mkCoqDerivation {
   displayVersion = { coq = false; };
   owner = "PrincetonUniversity";
   repo = "VST";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = range "8.12" "8.13"; out = "2.7.1"; }
     { case = "8.11"; out = "2.6"; }
diff --git a/pkgs/development/coq-modules/Velisarios/default.nix b/pkgs/development/coq-modules/Velisarios/default.nix
index 08322fb7fc40..dbe25aa5527a 100644
--- a/pkgs/development/coq-modules/Velisarios/default.nix
+++ b/pkgs/development/coq-modules/Velisarios/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "Velisarios";
   owner = "vrahli";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.range "8.6" "8.8" coq.coq-version then "20180221" else null;
 
   release."20180221".rev    = "e1eee1f10d5d46331a560bd8565ac101229d0d6b";
diff --git a/pkgs/development/coq-modules/Verdi/default.nix b/pkgs/development/coq-modules/Verdi/default.nix
index d3769eb2c4db..9c1434d809cd 100644
--- a/pkgs/development/coq-modules/Verdi/default.nix
+++ b/pkgs/development/coq-modules/Verdi/default.nix
@@ -1,10 +1,10 @@
-{ lib, mkCoqDerivation, coq, Cheerios, InfSeqExt, ssreflect, version ? null }:
+{ lib, mkCoqDerivation, coq, Cheerios, InfSeqExt, ssreflect, version ? null, origin ? null }:
 
 
 with lib; mkCoqDerivation {
   pname = "verdi";
   owner = "uwplse";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.7"; out = "20200131"; }
     { case = isEq "8.6"; out = "20181102"; }
diff --git a/pkgs/development/coq-modules/autosubst/default.nix b/pkgs/development/coq-modules/autosubst/default.nix
index a5f7cbb2f0b1..625015930dea 100644
--- a/pkgs/development/coq-modules/autosubst/default.nix
+++ b/pkgs/development/coq-modules/autosubst/default.nix
@@ -1,15 +1,18 @@
-{ lib, mkCoqDerivation, coq, mathcomp-ssreflect, version ? null }:
+{ lib, mkCoqDerivation, coq, mathcomp-ssreflect,
+  version ? null, origin ? null }:
 with lib;
 
 mkCoqDerivation {
-  pname = "autosubst";
+  pname   = "autosubst";
+  owner   = "uds-psl";
+  inherit version origin;
 
   release."1.7".rev    = "v1.7";
   release."1.7".sha256 = "sha256-qoyteQ5W2Noxf12uACOVeHhPLvgmTzrvEo6Ts+FKTGI=";
 
-  inherit version;
   defaultVersion = with versions; switch coq.coq-version [
-    { case = isGe "8.10"; out = "1.7"; }
+    { case = isGe "8.10";       out = "1.7"; }
+    { case = range "8.5" "8.7"; out = "5b40a32e"; }
   ] null;
 
   propagatedBuildInputs = [ mathcomp-ssreflect ];
diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
index 84dc92a3cd5f..bd5cc7d8a53d 100644
--- a/pkgs/development/coq-modules/bignums/default.nix
+++ b/pkgs/development/coq-modules/bignums/default.nix
@@ -1,10 +1,10 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "bignums";
   owner = "coq";
   displayVersion = { bignums = ""; };
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.isGe "8.5" coq.coq-version
     then "${coq.coq-version}.0" else null;
 
diff --git a/pkgs/development/coq-modules/category-theory/default.nix b/pkgs/development/coq-modules/category-theory/default.nix
index 339bcb9d6b09..cf697be4879f 100644
--- a/pkgs/development/coq-modules/category-theory/default.nix
+++ b/pkgs/development/coq-modules/category-theory/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, coq, ssreflect, equations, version ? null }:
+{ lib, mkCoqDerivation, coq, ssreflect, equations, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
 
@@ -10,7 +10,7 @@ with lib; mkCoqDerivation {
   release."20180709".rev    = "3b9ba7b26a64d49a55e8b6ccea570a7f32c11ead";
   release."20180709".sha256 = "0f2nr8dgn1ab7hr7jrdmr1zla9g9h8216q4yf4wnff9qkln8sbbs";
 
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = range "8.8" "8.9"; out = "20190414"; }
     { case = range "8.6" "8.7"; out = "20180709"; }
diff --git a/pkgs/development/coq-modules/contribs/default.nix b/pkgs/development/coq-modules/contribs/default.nix
index cb6dedca3551..2a76621c4787 100644
--- a/pkgs/development/coq-modules/contribs/default.nix
+++ b/pkgs/development/coq-modules/contribs/default.nix
@@ -1,8 +1,8 @@
 { lib, mkCoqDerivation, coq, callPackage }:
 
 with lib; let mkContrib = pname: coqs: param:
-  let contribVersion = {version ? null}: mkCoqDerivation ({
-      inherit pname version;
+  let contribVersion = {version ? null, origin ? null}: mkCoqDerivation ({
+      inherit pname version origin;
       owner = "coq-contribs";
       mlPlugin = true;
     } // optionalAttrs (builtins.elem coq.coq-version coqs) ({
diff --git a/pkgs/development/coq-modules/coq-bits/default.nix b/pkgs/development/coq-modules/coq-bits/default.nix
index 410280925dcc..936d05282a32 100644
--- a/pkgs/development/coq-modules/coq-bits/default.nix
+++ b/pkgs/development/coq-modules/coq-bits/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, mathcomp, version ? null }:
+{ lib, mkCoqDerivation, coq, mathcomp, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "coq-bits";
   repo = "bits";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.isGe "8.7" coq.version then "20190812" else null;
 
   release."20190812".rev    = "1.0.0";
diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 5bf0cd8f8351..20f249cc58f1 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, which, coq, version ? null }:
+{ lib, mkCoqDerivation, which, coq, version ? null, origin ? null }:
 
 with builtins; with lib; let
   elpi = coq.ocamlPackages.elpi.override (lib.switch coq.coq-version [
@@ -10,7 +10,7 @@ in mkCoqDerivation {
   pname = "elpi";
   repo  = "coq-elpi";
   owner = "LPCIC";
-  inherit version;
+  inherit version origin;
   defaultVersion = lib.switch coq.coq-version [
     { case = "8.13"; out = "1.10.1"; }
     { case = "8.12"; out = "1.8.3_8.12"; }
diff --git a/pkgs/development/coq-modules/coq-ext-lib/default.nix b/pkgs/development/coq-modules/coq-ext-lib/default.nix
index 6ba798ac328b..a66caf47f76f 100644
--- a/pkgs/development/coq-modules/coq-ext-lib/default.nix
+++ b/pkgs/development/coq-modules/coq-ext-lib/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation rec {
   pname = "coq-ext-lib";
   owner = "coq-ext-lib";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = range "8.8" "8.13"; out = "0.11.3"; }
     { case = "8.7";              out = "0.9.7"; }
diff --git a/pkgs/development/coq-modules/coq-haskell/default.nix b/pkgs/development/coq-modules/coq-haskell/default.nix
index 7caf754ae50a..786770052296 100644
--- a/pkgs/development/coq-modules/coq-haskell/default.nix
+++ b/pkgs/development/coq-modules/coq-haskell/default.nix
@@ -1,10 +1,10 @@
-{ lib, mkCoqDerivation, coq, ssreflect, version ? null }:
+{ lib, mkCoqDerivation, coq, ssreflect, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
 
   pname = "coq-haskell";
   owner = "jwiegley";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.range "8.5" "8.8" coq.coq-version then "20171215" else null;
   release."20171215".rev    = "e2cf8b270c2efa3b56fab1ef6acc376c2c3de968";
   release."20171215".sha256 = "09dq1vvshhlhgjccrhqgbhnq2hrys15xryfszqq11rzpgvl2zgdv";
diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
index 615c200c633e..df5e3597af6b 100644
--- a/pkgs/development/coq-modules/coqeal/default.nix
+++ b/pkgs/development/coq-modules/coqeal/default.nix
@@ -1,11 +1,11 @@
 { coq, mkCoqDerivation, mathcomp, bignums, paramcoq, multinomials,
-  lib, which, version ? null }:
+  lib, which, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
 
   pname = "CoqEAL";
   owner = "CoqEAL";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch [ coq.version mathcomp.version ]  [
       { cases = [ (isGe "8.10") (range "1.11.0" "1.12.0") ]; out = "1.0.5"; }
       { cases = [ (isGe "8.7") "1.11.0" ]; out = "1.0.4"; }
diff --git a/pkgs/development/coq-modules/coqhammer/default.nix b/pkgs/development/coq-modules/coqhammer/default.nix
index 93582745564e..b952fdc7be1c 100644
--- a/pkgs/development/coq-modules/coqhammer/default.nix
+++ b/pkgs/development/coq-modules/coqhammer/default.nix
@@ -1,7 +1,7 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
-  inherit version;
+  inherit version origin;
   pname = "coqhammer";
   owner = "lukaszcz";
   defaultVersion = with versions; switch coq.coq-version [
diff --git a/pkgs/development/coq-modules/coqprime/default.nix b/pkgs/development/coq-modules/coqprime/default.nix
index d738041d5d23..240f0718d510 100644
--- a/pkgs/development/coq-modules/coqprime/default.nix
+++ b/pkgs/development/coq-modules/coqprime/default.nix
@@ -1,10 +1,10 @@
-{ which, lib, mkCoqDerivation, coq, bignums, version ? null }:
+{ which, lib, mkCoqDerivation, coq, bignums, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
 
   pname = "coqprime";
   owner = "thery";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = range "8.12" "8.13"; out = "8.12"; }
     { case = range "8.10" "8.11"; out = "8.10"; }
diff --git a/pkgs/development/coq-modules/coqtail-math/default.nix b/pkgs/development/coq-modules/coqtail-math/default.nix
index 891d1fae62c0..f571a1cc87f8 100644
--- a/pkgs/development/coq-modules/coqtail-math/default.nix
+++ b/pkgs/development/coq-modules/coqtail-math/default.nix
@@ -1,11 +1,11 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib;
 
 mkCoqDerivation {
   pname = "coqtail-math";
   owner = "coq-community";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.range "8.11" "8.13" coq.coq-version then "20201124" else null;
   release."20201124".rev    = "5c22c3d7dcd8cf4c47cf84a281780f5915488e9e";
   release."20201124".sha256 = "sha256-wd+Lh7dpAD4zfpyKuztDmSFEZo5ZiFrR8ti2jUCVvoQ=";
diff --git a/pkgs/development/coq-modules/coquelicot/default.nix b/pkgs/development/coq-modules/coquelicot/default.nix
index b7f5802b9d40..3f0c264d15fe 100644
--- a/pkgs/development/coq-modules/coquelicot/default.nix
+++ b/pkgs/development/coq-modules/coquelicot/default.nix
@@ -1,11 +1,11 @@
 { lib, mkCoqDerivation, which, autoconf,
-  coq, ssreflect, version ? null }:
+  coq, ssreflect, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "coquelicot";
   owner = "coquelicot";
   domain = "gitlab.inria.fr";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.8" ;        out = "3.2.0"; }
     { case = range "8.8" "8.13"; out = "3.1.0"; }
diff --git a/pkgs/development/coq-modules/corn/default.nix b/pkgs/development/coq-modules/corn/default.nix
index 6910f487c64e..37e921351069 100644
--- a/pkgs/development/coq-modules/corn/default.nix
+++ b/pkgs/development/coq-modules/corn/default.nix
@@ -1,8 +1,8 @@
-{ lib, mkCoqDerivation, coq, bignums, math-classes, version ? null }:
+{ lib, mkCoqDerivation, coq, bignums, math-classes, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation rec {
   pname = "corn";
-  inherit version;
+  inherit version origin;
   defaultVersion = switch coq.coq-version [
     { case = "8.6"; out = "8.8.1"; }
     { case = (versions.range "8.7" "8.12"); out = "8.12.0"; }
diff --git a/pkgs/development/coq-modules/dpdgraph/default.nix b/pkgs/development/coq-modules/dpdgraph/default.nix
index 203b8bb1b2ba..b97515443817 100644
--- a/pkgs/development/coq-modules/dpdgraph/default.nix
+++ b/pkgs/development/coq-modules/dpdgraph/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, autoreconfHook, coq, version ? null }:
+{ lib, mkCoqDerivation, autoreconfHook, coq, version ? null, origin ? null }:
 
 with lib;
 let hasWarning = versionAtLeast coq.ocamlPackages.ocaml.version "4.08"; in
@@ -7,7 +7,7 @@ mkCoqDerivation {
   pname = "dpdgraph";
   owner = "Karmaki";
   repo = "coq-dpdgraph";
-  inherit version;
+  inherit version origin;
   defaultVersion = switch coq.coq-version [
     { case = "8.13"; out = "0.6.9"; }
     { case = "8.12"; out = "0.6.8"; }
diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
index d19d3826c742..12f97cf20012 100644
--- a/pkgs/development/coq-modules/equations/default.nix
+++ b/pkgs/development/coq-modules/equations/default.nix
@@ -1,10 +1,10 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "equations";
   owner = "mattam82";
   repo = "Coq-Equations";
-  inherit version;
+  inherit version origin;
   defaultVersion = switch coq.coq-version [
     { case = "8.13"; out = "1.2.4+coq8.13"; }
     { case = "8.12"; out = "1.2.4+coq8.12"; }
diff --git a/pkgs/development/coq-modules/fiat/HEAD.nix b/pkgs/development/coq-modules/fiat/HEAD.nix
index 47f097a34b2e..430973045b5d 100644
--- a/pkgs/development/coq-modules/fiat/HEAD.nix
+++ b/pkgs/development/coq-modules/fiat/HEAD.nix
@@ -1,11 +1,11 @@
-{lib, mkCoqDerivation, coq, python27, version ? null }:
+{lib, mkCoqDerivation, coq, python27, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation rec {
   pname = "fiat";
   owner = "mit-plv";
   repo = "fiat";
   displayVersion = { fiat = v: "unstable-${v}"; };
-  inherit version;
+  inherit version origin;
   defaultVersion = if coq.coq-version == "8.5" then "2016-10-24" else null;
   release."2016-10-24".rev    = "7feb6c64be9ebcc05924ec58fe1463e73ec8206a";
   release."2016-10-24".sha256 = "0griqc675yylf9rvadlfsabz41qy5f5idya30p5rv6ysiakxya64";
diff --git a/pkgs/development/coq-modules/flocq/default.nix b/pkgs/development/coq-modules/flocq/default.nix
index 2598d4e233eb..16f001d861a8 100644
--- a/pkgs/development/coq-modules/flocq/default.nix
+++ b/pkgs/development/coq-modules/flocq/default.nix
@@ -1,11 +1,11 @@
 { lib, bash, which, autoconf, automake,
-  mkCoqDerivation, coq, version ? null }:
+  mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "flocq";
   owner = "flocq";
   domain = "gitlab.inria.fr";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.7";        out = "3.3.1"; }
     { case = range "8.5" "8.8"; out = "2.6.1"; }
diff --git a/pkgs/development/coq-modules/fourcolor/default.nix b/pkgs/development/coq-modules/fourcolor/default.nix
index 4de6e2da8b51..6edfe41294ad 100644
--- a/pkgs/development/coq-modules/fourcolor/default.nix
+++ b/pkgs/development/coq-modules/fourcolor/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, coq, mathcomp, version ? null }:
+{ lib, mkCoqDerivation, coq, mathcomp, version ? null, origin ? null }:
 with lib;
 
 mkCoqDerivation {
@@ -8,7 +8,7 @@ mkCoqDerivation {
   release."1.2.3".rev    = "v1.2.3";
   release."1.2.3".sha256 = "sha256-gwKfUa74fIP7j+2eQgnLD7AswjCtOFGHGaIWb4qI0n4=";
 
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch mathcomp.version [
     { case = pred.inter (isGe "1.11.0") (isLt "1.13"); out = "1.2.3"; }
   ] null;
diff --git a/pkgs/development/coq-modules/gappalib/default.nix b/pkgs/development/coq-modules/gappalib/default.nix
index a835d53fdedb..dae32f126058 100644
--- a/pkgs/development/coq-modules/gappalib/default.nix
+++ b/pkgs/development/coq-modules/gappalib/default.nix
@@ -1,11 +1,11 @@
-{ which, lib, mkCoqDerivation, autoconf, coq, flocq, version ? null }:
+{ which, lib, mkCoqDerivation, autoconf, coq, flocq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "gappalib";
   repo = "coq";
   owner = "gappa";
   domain = "gitlab.inria.fr";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.isGe "8.8" coq.coq-version then "1.4.5" else null;
   release."1.4.5".sha256 = "081hib1d9wfm29kis390qsqch8v6fs3q71g2rgbbzx5y5cf48n9k";
   release."1.4.4".sha256 = "114q2hgw64j6kqa9mg3qcp1nlf0ia46z2xadq81fnkxqm856ml7l";
diff --git a/pkgs/development/coq-modules/goedel/default.nix b/pkgs/development/coq-modules/goedel/default.nix
index f6ed9491e98c..373dfa323d19 100644
--- a/pkgs/development/coq-modules/goedel/default.nix
+++ b/pkgs/development/coq-modules/goedel/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, coq, hydra-battles, pocklington, version ? null }:
+{ lib, mkCoqDerivation, coq, hydra-battles, pocklington, version ? null, origin ? null }:
 with lib;
 
 mkCoqDerivation {
@@ -8,7 +8,7 @@ mkCoqDerivation {
   release."8.12.0".rev    = "v8.12.0";
   release."8.12.0".sha256 = "sha256-4lAwWFHGUzPcfHI9u5b+N+7mQ0sLJ8bH8beqQubfFEQ=";
 
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.11"; out = "8.12.0"; }
   ] null;
diff --git a/pkgs/development/coq-modules/heq/default.nix b/pkgs/development/coq-modules/heq/default.nix
index 4bf9139b4947..d339fe5e9561 100644
--- a/pkgs/development/coq-modules/heq/default.nix
+++ b/pkgs/development/coq-modules/heq/default.nix
@@ -1,11 +1,11 @@
-{lib, fetchzip, mkCoqDerivation, coq, version ? null }:
+{lib, fetchzip, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "heq";
   repo = "Heq";
   owner = "gil";
   domain = "mpi-sws.org";
-  inherit version fetcher;
+  inherit version origin fetcher;
   defaultVersion = if versions.isLt "8.8" coq.coq-version then "0.92" else null;
   release."0.92".sha256 = "0cf8y6728n81wwlbpq3vi7l2dbzi7759klypld4gpsjjp1y1fj74";
 
diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index dabcc44261b5..d32a1b33f143 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, which, coq, coq-elpi, version ? null }:
+{ lib, mkCoqDerivation, which, coq, coq-elpi, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "hierarchy-builder";
   owner = "math-comp";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.12";         out = "1.0.0"; }
     { case = range "8.11" "8.12"; out = "0.10.0"; }
diff --git a/pkgs/development/coq-modules/hydra-battles/default.nix b/pkgs/development/coq-modules/hydra-battles/default.nix
index a74eec4b64fc..0d701e19d1ac 100644
--- a/pkgs/development/coq-modules/hydra-battles/default.nix
+++ b/pkgs/development/coq-modules/hydra-battles/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, coq, mathcomp, equations, paramcoq, version ? null }:
+{ lib, mkCoqDerivation, coq, mathcomp, equations, paramcoq, version ? null, origin ? null }:
 with lib;
 
 mkCoqDerivation {
@@ -8,7 +8,7 @@ mkCoqDerivation {
   release."0.3".rev    = "v0.3";
   release."0.3".sha256 = "sha256-rXP/vJqVEg2tN/I9LWV13YQ1+C7M6lzGu3oI+7pSZzg=";
 
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.11"; out = "0.3"; }
   ] null;
diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
index cdb904523651..802f52934e6b 100644
--- a/pkgs/development/coq-modules/interval/default.nix
+++ b/pkgs/development/coq-modules/interval/default.nix
@@ -1,10 +1,11 @@
-{ lib, mkCoqDerivation, which, autoconf, coq, coquelicot, flocq, bignums ? null, version ? null }:
+{ lib, mkCoqDerivation, which, autoconf, coq, coquelicot, flocq
+, bignums ? null, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "interval";
   owner = "coqinterval";
   domain = "gitlab.inria.fr";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.8" ;        out = "4.1.1"; }
     { case = range "8.8" "8.12"; out = "4.0.0"; }
diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
index d2d9870f3209..ac04f9d8fff0 100644
--- a/pkgs/development/coq-modules/iris/default.nix
+++ b/pkgs/development/coq-modules/iris/default.nix
@@ -1,16 +1,16 @@
-{ lib, mkCoqDerivation, coq, stdpp, version ? null }:
+{ lib, mkCoqDerivation, coq, stdpp, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation rec {
   pname = "iris";
   domain = "gitlab.mpi-sws.org";
   owner = "iris";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.11";        out = "3.4.0"; }
     { case = range "8.9" "8.11"; out = "3.3.0"; }
   ] null;
   release."3.4.0".sha256 = "0vdc2mdqn5jjd6yz028c0c6blzrvpl0c7apx6xas7ll60136slrb";
-  release."3.3.0".sha256 = "0az4gkp5m8sq0p73dlh0r7ckkzhk7zkg5bndw01bdsy5ywj0vilp";
+
   releaseRev = v: "iris-${v}";
 
   propagatedBuildInputs = [ stdpp ];
diff --git a/pkgs/development/coq-modules/ltac2/default.nix b/pkgs/development/coq-modules/ltac2/default.nix
index 1d0d03fb7f7c..660abcb3648b 100644
--- a/pkgs/development/coq-modules/ltac2/default.nix
+++ b/pkgs/development/coq-modules/ltac2/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, which, coq, version ? null }:
+{ lib, mkCoqDerivation, which, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "ltac2";
   owner = "coq";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = "8.10"; out = "0.3"; }
     { case = "8.9";  out = "0.2"; }
diff --git a/pkgs/development/coq-modules/math-classes/default.nix b/pkgs/development/coq-modules/math-classes/default.nix
index c5bd1098c0b4..2aeeb4f80358 100644
--- a/pkgs/development/coq-modules/math-classes/default.nix
+++ b/pkgs/development/coq-modules/math-classes/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, bignums, version ? null }:
+{ lib, mkCoqDerivation, coq, bignums, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
 
   pname = "math-classes";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.range "8.6" "8.12" coq.coq-version then "8.12.0" else null;
   release."8.12.0".sha256 = "14nd6a08zncrl5yg2gzk0xf4iinwq4hxnsgm4fyv07ydbkxfb425";
 
diff --git a/pkgs/development/coq-modules/mathcomp-abel/default.nix b/pkgs/development/coq-modules/mathcomp-abel/default.nix
index 2a8c006b27cb..bd46a7f88297 100644
--- a/pkgs/development/coq-modules/mathcomp-abel/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-abel/default.nix
@@ -1,4 +1,4 @@
-{ coq, mkCoqDerivation, mathcomp, mathcomp-real-closed, lib, version ? null }:
+{ coq, mkCoqDerivation, mathcomp, mathcomp-real-closed, lib, version ? null, origin ? null }:
 
 mkCoqDerivation {
 
@@ -8,7 +8,7 @@ mkCoqDerivation {
 
   release."1.0.0".sha256 = "190jd8hb8anqsvr9ysr514pm5sh8qhw4030ddykvwxx9d9q6rbp3";
 
-  inherit version;
+  inherit version origin;
   defaultVersion = with lib; with versions; switch [ coq.version mathcomp.version ]  [
       { cases = [ (range "8.10" "8.13") (range "1.11.0" "1.12.0") ]; out = "1.0.0"; }
     ] null;
diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index 003727c608fc..dd1a6053e1e2 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -1,8 +1,8 @@
 { coq, mkCoqDerivation, mathcomp, mathcomp-finmap, mathcomp-bigenough, mathcomp-real-closed,
-  hierarchy-builder, lib, version ? null }:
+  hierarchy-builder, lib, version ? null, origin ? null }:
 
 with lib;
-let mca = mkCoqDerivation {
+mkCoqDerivation (mca: {
 
   namePrefix = [ "coq" "mathcomp" ];
   pname = "analysis";
@@ -14,7 +14,7 @@ let mca = mkCoqDerivation {
   release."0.3.1".sha256 = "1iad288yvrjv8ahl9v18vfblgqb1l5z6ax644w49w9hwxs93f2k8";
   release."0.2.3".sha256 = "0p9mr8g1qma6h10qf7014dv98ln90dfkwn76ynagpww7qap8s966";
 
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch [ coq.version mathcomp.version ]  [
       { cases = [ (range "8.11" "8.13") "1.12.0" ];             out = "0.3.6"; }
       { cases = [ (range "8.11" "8.13") "1.11.0" ];             out = "0.3.4"; }
@@ -25,19 +25,12 @@ let mca = mkCoqDerivation {
 
   propagatedBuildInputs =
     [ mathcomp.ssreflect mathcomp.field
-      mathcomp-finmap mathcomp-bigenough mathcomp-real-closed ];
+      mathcomp-finmap mathcomp-bigenough mathcomp-real-closed ]
+    ++ optional (versions.isGe "0.3.4" mca.version) hierarchy-builder;
 
   meta = {
     description = "Analysis library compatible with Mathematical Components";
     maintainers = [ maintainers.cohencyril ];
     license = licenses.cecill-c;
   };
-}; in
-mca.overrideAttrs (o:
-  let ext = { propagatedBuildInputs = o.propagatedBuildInputs
-                                      ++ [ hierarchy-builder ]; };
-  in with versions; switch o.version [
-    {case = "dev";        out = ext;}
-    {case = isGe "0.3.4"; out = ext;}
-  ] {}
-)
+})
diff --git a/pkgs/development/coq-modules/mathcomp-bigenough/default.nix b/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
index 296bd738928f..2e2779655f84 100644
--- a/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
@@ -1,4 +1,4 @@
-{ coq, mkCoqDerivation, mathcomp, lib, version ? null }:
+{ coq, mkCoqDerivation, mathcomp, lib, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
 
@@ -7,7 +7,7 @@ with lib; mkCoqDerivation {
   owner = "math-comp";
 
   release = { "1.0.0".sha256 = "10g0gp3hk7wri7lijkrqna263346wwf6a3hbd4qr9gn8hmsx70wg"; };
-  inherit version;
+  inherit version origin;
   defaultVersion = "1.0.0";
 
   propagatedBuildInputs = [ mathcomp.ssreflect ];
diff --git a/pkgs/development/coq-modules/mathcomp-finmap/default.nix b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
index c506d07e4574..0d339d01002e 100644
--- a/pkgs/development/coq-modules/mathcomp-finmap/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
@@ -1,11 +1,11 @@
-{ coq, mkCoqDerivation, mathcomp, lib, version ? null }:
+{ coq, mkCoqDerivation, mathcomp, lib, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
 
   namePrefix = [ "coq" "mathcomp" ];
   pname = "finmap";
   owner = "math-comp";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch [ coq.version mathcomp.version ]  [
       { cases = [ (isGe "8.10")          (range "1.11" "1.12") ]; out = "1.5.1"; }
       { cases = [ (range "8.7" "8.11")   "1.11.0" ];              out = "1.5.0"; }
diff --git a/pkgs/development/coq-modules/mathcomp-real-closed/default.nix b/pkgs/development/coq-modules/mathcomp-real-closed/default.nix
index dbd1550c6a7a..0ad49d92d87d 100644
--- a/pkgs/development/coq-modules/mathcomp-real-closed/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-real-closed/default.nix
@@ -1,12 +1,12 @@
 { coq, mkCoqDerivation, mathcomp, mathcomp-bigenough,
-  lib, version ? null }:
+  lib, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
 
   namePrefix = [ "coq" "mathcomp" ];
   pname = "real-closed";
   owner = "math-comp";
-  inherit version;
+  inherit version origin;
   release = {
     "1.1.2".sha256 = "0907x4nf7nnvn764q3x9lx41g74rilvq5cki5ziwgpsdgb98pppn";
     "1.1.1".sha256 = "0ksjscrgq1i79vys4zrmgvzy2y4ylxa8wdsf4kih63apw6v5ws6b";
diff --git a/pkgs/development/coq-modules/mathcomp-zify/default.nix b/pkgs/development/coq-modules/mathcomp-zify/default.nix
index 65af999d08f2..3b9ab4389cf5 100644
--- a/pkgs/development/coq-modules/mathcomp-zify/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-zify/default.nix
@@ -1,10 +1,10 @@
-{ lib, mkCoqDerivation, coq, mathcomp-algebra, version ? null }:
+{ lib, mkCoqDerivation, coq, mathcomp-algebra, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation rec {
   pname = "mathcomp-zify";
   repo = "mczify";
   owner = "math-comp";
-  inherit version;
+  inherit version origin;
 
   defaultVersion = with versions;
      switch [ coq.coq-version mathcomp-algebra.version ] [
diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index 4637edebdb77..340593f53ce6 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -12,7 +12,7 @@
 
 { lib, ncurses, which, graphviz, lua, fetchzip,
   mkCoqDerivation, recurseIntoAttrs, withDoc ? false, single ? false,
-  coqPackages, coq, ocamlPackages, version ? null }@args:
+  coqPackages, coq, ocamlPackages, version ? null, origin ? null }@args:
 with builtins // lib;
 let
   repo  = "math-comp";
@@ -53,7 +53,7 @@ let
         echo "-R . mathcomp.all" >> Make
       '';
       derivation = mkCoqDerivation ({
-        inherit version pname defaultVersion release releaseRev repo owner;
+        inherit version origin pname defaultVersion release releaseRev repo owner;
 
         nativeBuildInputs = optionals withDoc [ graphviz lua ];
         mlPlugin = versions.isLe "8.6" coq.coq-version;
diff --git a/pkgs/development/coq-modules/metalib/default.nix b/pkgs/development/coq-modules/metalib/default.nix
index 14f1bab574ad..57c037b5bbf9 100644
--- a/pkgs/development/coq-modules/metalib/default.nix
+++ b/pkgs/development/coq-modules/metalib/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "metalib";
   owner = "plclub";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.range "8.10" "8.13" coq.coq-version then "20200527" else null;
   release."20200527".rev    = "597fd7d0c93eb159274e84a39d554f10f1efccf8";
   release."20200527".sha256 = "0wbypc05d2lqfm9qaw98ynr5yc1p0ipsvyc3bh1rk9nz7zwirmjs";
diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
index dfa6a63571fd..4f8d424ee66f 100644
--- a/pkgs/development/coq-modules/multinomials/default.nix
+++ b/pkgs/development/coq-modules/multinomials/default.nix
@@ -1,11 +1,11 @@
 { coq, mkCoqDerivation, mathcomp, mathcomp-finmap, mathcomp-bigenough,
-  lib, version ? null, useDune2 ? false }@args:
+  lib, version ? null, origin ? null, useDune2 ? false }@args:
 with lib; mkCoqDerivation {
 
   namePrefix = [ "coq" "mathcomp" ];
   pname = "multinomials";
   owner = "math-comp";
-  inherit version;
+  inherit version origin;
   defaultVersion =  with versions; switch [ coq.version mathcomp.version ] [
       { cases = [ (range "8.10" "8.13") "1.12.0" ];             out = "1.5.4"; }
       { cases = [ (range "8.10" "8.12") "1.12.0" ];             out = "1.5.3"; }
diff --git a/pkgs/development/coq-modules/odd-order/default.nix b/pkgs/development/coq-modules/odd-order/default.nix
index adc4e3a59477..9f968934b8df 100644
--- a/pkgs/development/coq-modules/odd-order/default.nix
+++ b/pkgs/development/coq-modules/odd-order/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, mathcomp, version ? null }:
+{ lib, mkCoqDerivation, mathcomp, version ? null, origin ? null }:
 with lib;
 
 mkCoqDerivation {
@@ -8,7 +8,7 @@ mkCoqDerivation {
   release."1.12.0".rev    = "mathcomp-odd-order.1.12.0";
   release."1.12.0".sha256 = "sha256-omsfdc294CxKAHNMMeqJCcVimvyRCHgxcQ4NJOWSfNM=";
 
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch mathcomp.character.version [
     { case = pred.union (isGe "1.10.0") (isEq "dev"); out = "1.12.0"; }
   ] null;
diff --git a/pkgs/development/coq-modules/paco/default.nix b/pkgs/development/coq-modules/paco/default.nix
index 900e52f1682b..5ab77234b551 100644
--- a/pkgs/development/coq-modules/paco/default.nix
+++ b/pkgs/development/coq-modules/paco/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "paco";
   owner = "snu-sf";
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.6";         out = "4.0.2"; }
     { case = range "8.5" "8.8";  out = "1.2.8"; }
diff --git a/pkgs/development/coq-modules/paramcoq/default.nix b/pkgs/development/coq-modules/paramcoq/default.nix
index 8f2ef30d37cc..bd3c65de5f47 100644
--- a/pkgs/development/coq-modules/paramcoq/default.nix
+++ b/pkgs/development/coq-modules/paramcoq/default.nix
@@ -1,8 +1,8 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "paramcoq";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.range "8.7" "8.13" coq.coq-version
     then "1.1.2+coq${coq.coq-version}" else null;
   displayVersion = { paramcoq = "1.1.2"; };
diff --git a/pkgs/development/coq-modules/pocklington/default.nix b/pkgs/development/coq-modules/pocklington/default.nix
index 111bffeca2c9..e187986ace65 100644
--- a/pkgs/development/coq-modules/pocklington/default.nix
+++ b/pkgs/development/coq-modules/pocklington/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 with lib;
 
 mkCoqDerivation {
@@ -8,7 +8,7 @@ mkCoqDerivation {
   release."8.12.0".rev    = "v8.12.0";
   release."8.12.0".sha256 = "sha256-0xBrw9+4g14niYdNqp0nx00fPJoSSnaDSDEaIVpPfjs=";
 
-  inherit version;
+  inherit version origin;
   defaultVersion = with versions; switch coq.coq-version [
     { case = isGe "8.7"; out = "8.12.0"; }
   ] null;
diff --git a/pkgs/development/coq-modules/simple-io/default.nix b/pkgs/development/coq-modules/simple-io/default.nix
index 3631bdd54bf4..1cad26aa033d 100644
--- a/pkgs/development/coq-modules/simple-io/default.nix
+++ b/pkgs/development/coq-modules/simple-io/default.nix
@@ -1,10 +1,10 @@
-{ lib, mkCoqDerivation, coq, coq-ext-lib, version ? null }:
+{ lib, mkCoqDerivation, coq, coq-ext-lib, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation {
   pname = "simple-io";
   owner = "Lysxia";
   repo = "coq-simple-io";
-  inherit version;
+  inherit version origin;
   defaultVersion = if versions.range "8.7" "8.13" coq.coq-version then "1.3.0" else null;
   release."1.3.0".sha256 = "1yp7ca36jyl9kz35ghxig45x6cd0bny2bpmy058359p94wc617ax";
   extraBuildInputs = (with coq.ocamlPackages; [ ocaml ocamlbuild ]);
diff --git a/pkgs/development/coq-modules/stdpp/default.nix b/pkgs/development/coq-modules/stdpp/default.nix
index 604a3f48f87b..6918fb0b64dc 100644
--- a/pkgs/development/coq-modules/stdpp/default.nix
+++ b/pkgs/development/coq-modules/stdpp/default.nix
@@ -1,8 +1,8 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; mkCoqDerivation rec {
   pname = "stdpp";
-  inherit version;
+  inherit version origin;
   domain = "gitlab.mpi-sws.org";
   owner = "iris";
   defaultVersion = with versions; switch coq.coq-version [
diff --git a/pkgs/development/coq-modules/tlc/default.nix b/pkgs/development/coq-modules/tlc/default.nix
index 1e212b44e725..966db7bf990f 100644
--- a/pkgs/development/coq-modules/tlc/default.nix
+++ b/pkgs/development/coq-modules/tlc/default.nix
@@ -1,9 +1,9 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coq, version ? null, origin ? null }:
 
 with lib; (mkCoqDerivation {
   pname = "tlc";
   owner = "charguer";
-  inherit version;
+  inherit version origin;
   displayVersion = { tlc = false; };
   defaultVersion = with versions; switch coq.coq-version [
     { case = range "8.12" "8.13"; out = "20210316"; }
diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index 642a249e4937..f57bf56188fb 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -1,8 +1,9 @@
 { stdenv, lib, fetchzip, buildDunePackage, camlp5
 , ppxlib, ppx_deriving, re, perl, ncurses
-, version ? "1.13.5"
+, version ? "1.13.5", origin ? null,
 }:
-with lib;
+let lib' = import ../../../build-support/coq/extra-lib.nix {inherit lib;}; in
+with lib';
 let fetched = import ../../../build-support/coq/meta-fetch/default.nix
   {inherit lib stdenv fetchzip; } ({
     release."1.13.5".sha256 = "02a6r23mximrdvs6kgv6rp0r2dgk7zynbs99nn7lphw2c4189kka";
@@ -11,8 +12,9 @@ let fetched = import ../../../build-support/coq/meta-fetch/default.nix
     release."1.12.0".sha256 = "1agisdnaq9wrw3r73xz14yrq3wx742i6j8i5icjagqk0ypmly2is";
     release."1.11.4".sha256 = "1m0jk9swcs3jcrw5yyw5343v8mgax238cjb03s8gc4wipw1fn9f5";
     releaseRev = v: "v${v}";
+    combined = true;
     location = { domain = "github.com"; owner = "LPCIC"; repo = "elpi"; };
-  }) version;
+  }) { inherit origin version; pname = "elpi"; };
 in
 buildDunePackage rec {
   pname = "elpi";
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 1ac8c4c40057..af4eedc6a67c 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -97,8 +97,8 @@ let
               else v))
       ) (lib.attrNames set)
     );
-  mkCoq = version: callPackage ../applications/science/logic/coq {
-    inherit version ocamlPackages_4_05 ocamlPackages_4_09 ocamlPackages_4_10;
+  mkCoq = origin: callPackage ../applications/science/logic/coq {
+    inherit origin ocamlPackages_4_05 ocamlPackages_4_09 ocamlPackages_4_10;
   };
 in rec {
 
