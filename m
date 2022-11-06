From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] feat: lispPackagesLite: Nix-only Common Lisp
Date: Sun, 06 Nov 2022 13:11:33 +0000
Message-ID: <199851.patch.6ca8ee0c1a4d@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/6ca8ee0c1a4d0e7dba12958c2a09f37437f7af35
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still WIP, but it’s a viable POC.
---
 pkgs/development/lisp-modules-lite/README.md  |  27 ++
 .../development/lisp-modules-lite/default.nix | 290 ++++++++++++++++++
 .../lisp-modules-lite/packages.nix            | 251 +++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 570 insertions(+)
 create mode 100644 pkgs/development/lisp-modules-lite/README.md
 create mode 100644 pkgs/development/lisp-modules-lite/default.nix
 create mode 100644 pkgs/development/lisp-modules-lite/packages.nix

diff --git a/pkgs/development/lisp-modules-lite/README.md b/pkgs/development/lisp-modules-lite/README.md
new file mode 100644
index 000000000000..71a4188fa22d
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/README.md
@@ -0,0 +1,27 @@
+# Nix Packages Lite
+
+Nix-only implementation of a lispDerivation builder.
+
+Called Lite because it’s relatively low complexity (LoC and layers of indirection) compared to the other two lisp module implementations.
+
+## Features
+
+(or anti features, depending on your POV)
+
+- No QuickLisp
+- No pre-build step to check-in .nix code: the .nix you see is everything you need
+- All packages are independently tracked, loaded from authoritative source, and can be independently updated
+- Supports multi-system source repositories (e.g. cl-async exports cl-async, cl-async-ssl, cl-async-repl) with different dependencies
+- Fully relies ASDFv3 for finding systems: no path or system name rewriting
+- Leaves source repositories intact: no .asd file mangling
+- Automatic dependency resolution of all lisp modules
+- Automatic “deduplication” of lisp modules in dependency graph (i.e. any source derivation is only ever included once, and all systems for which it’s being loaded are passed in that one single call)
+- Very slow
+
+## TODO
+
+- Examples
+- More packages (sub-todo: specify which packages are must-haves)
+- Document the API (lispDerivation and lispMultiDerivation)
+- Document how to overwrite a package
+- Don’t use `CL_SOURCE_REGISTRY` but use source map files?
diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
new file mode 100644
index 000000000000..902cc4319e02
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/default.nix
@@ -0,0 +1,290 @@
+{ pkgs ? import ../../.. {} }:
+
+with pkgs.lib;
+
+# Wrap everything in a top level struct for callPackage
+let root = rec {
+  a = attrsets;
+  b = builtins;
+  l = lists;
+  s = strings;
+  t = trivial;
+  callPackage = callPackageWith ({ inherit pkgs; } // root);
+
+  # The obvious signature for pipe. Who wants ltr? (Clarification: putting the
+  # function pipeline first and the value second allows using rpipe in
+  # point-free context. See other uses in this file.)
+  rpipe = t.flip pipe;
+
+  # Turn a derivation path into an actual derivation object. When cast to a
+  # string, a derivation object becomes its out path, rather than the .drv file.
+  # (Is this normal the normal way to do this?)
+  load_deriv = drv: import drv;
+
+  # Get all context /derivations/ for this string. I have a feeling this is not
+  # what contexts are for. Or, actually, they kind of are, really.
+  getContexts = rpipe [ b.getContext b.attrNames (map load_deriv) ];
+  # (example of point-free rpipe)
+
+  # Join all context derivations of str by the given separator. DISCARDS ACTUAL
+  # CONTENTS OF STR!
+  joinContext = sep: str: s.concatStringsSep sep (getContexts str);
+
+  # Create an empty string with the same context as the given string
+  emptyCopyWithContext = str: s.addContextFrom str "";
+
+  # Turn a derivation path into a context-less string. There is a reason this is
+  # not in the stdlib.
+  drvStrWithoutContext = rpipe [ toString b.getContext b.attrNames l.head ];
+
+  # optionalKeys [ "a" "b" ] { a = 1; b = 2; c = 3; }
+  # => { a = 1; b = 2; }
+  # optionalKeys [ ] { a = 1; b = 2; c = 3; }
+  # => { }
+  # optionalKeys [ "a" "b" ] { a = 1; }
+  # => { a = 1; }
+  # optionalKeys [ "a" "b" ] { }
+  # => { }
+  optionalKeys = keys: a.filterAttrs (k: v: b.elem k keys);
+
+  # This is a /nested/ union operation on attrsets: if you have e.g. a 2-layer
+  # deep set (so a set of sets, so [ { String => { String => T } } ]), you can
+  # pass 2 here to union them all.
+  #
+  # s = [
+  #       { foo = { foo-bar = true ; foo-bim = true ; } ; }
+  #       { foo = { foo-zom = true ; } ; bar = { bar-a = true ; } ; }
+  # ]
+  #
+  # nestedUnion (_: true) 1 s
+  # => { foo = true; bar = true; }
+  # nestedUnion (_: true) 2 s
+  # => {
+  #      bar = { bar-a = true; };
+  #      foo = { foo-bar = true; foo-bim = true; foo-zom = true; };
+  #    }
+  #
+  # This convention is inspired by the representation of string context.
+  #
+  # The item function is a generator for the leaf nodes. It is passed the list
+  # of values to union.
+  nestedUnion = item: n: sets:
+    if n == 0
+    then item sets
+    else
+      a.zipAttrsWith (_: vals: nestedUnion item (n - 1) vals) sets;
+
+  getLispDeps = x: x.CL_SOURCE_REGISTRY or "";
+
+  lisp-load-op = sys: "(asdf:load-system :${sys})";
+
+  buildScript = name: systems: pkgs.writeText "load-${name}.lisp" ''
+    (require :asdf)
+    ${b.concatStringsSep "\n" (map lisp-load-op systems)}
+  '';
+
+  # TODO: Customizable lisp.
+  sbcl = file: ''"${pkgs.sbcl}/bin/sbcl" --script "${file}"'';
+
+  # If argument is a function, call it with a constant value. Otherwise pass it
+  # through.
+  callIfFunc = val: f: if t.isFunction f then f val else f;
+
+  # Internal helper function: build a lisp derivation from this source, for the
+  # specific given systems. The idea here is that when two separate packages
+  # include the same src, but both for a different system, using a (caller
+  # managed) systems map they end up passing the same list of systems to this
+  # function, and it ends up resolving to the same derivation.
+  lispDerivationForSystems = {
+    lispSystems,
+    lisp,
+    lispDependencies ? [],
+    CL_SOURCE_REGISTRY ? "",
+    ...
+  } @ args:
+    assert length lispSystems > 0;
+    let
+      # I use naturalSort because it’s an easy way to sort a list strings in Nix
+      # but any sort will do. What’s important is that this is deterministically
+      # sorted.
+      systems' = l.naturalSort lispSystems;
+      # Clean out the arguments to this function which aren’t deriv props. Leave
+      # in the systems because it’s a useful and harmless prop.
+      derivArgs = b.removeAttrs args ["lispDependencies" "lisp"];
+      pname = "${b.concatStringsSep "_" systems'}";
+
+      # Add here all "standard" derivation args which we want to make system
+      # dependent.
+      stdArgs = [
+        "buildInputs"
+        "buildPhase"
+        "installPhase"
+      ];
+      localizedArgs = a.mapAttrs (_: callIfFunc systems') (optionalKeys stdArgs args);
+    in
+      pkgs.stdenv.mkDerivation (derivArgs // {
+        inherit pname;
+        name = "system-${pname}";
+        # Store .fasl files next to the respective .lisp file
+        ASDF_OUTPUT_TRANSLATIONS = "/:/";
+        # Like lisp-modules-new, pre-build every package independently.
+        #
+        # Reason to do this: packages like libuv contain quite complex build
+        # steps, and letting the final derivation do all the work becomes
+        # untenable.
+        # TODO: How to combine this with user supplied args? What’s the expected
+        # UX?
+        buildPhase = ''
+          # Import current package from PWD
+          export CL_SOURCE_REGISTRY="$PWD''${CL_SOURCE_REGISTRY:+:$CL_SOURCE_REGISTRY}"
+          env | grep CL_SOURCE_REGISTRY
+          ${lisp (buildScript pname systems')}
+        '';
+        installPhase = ''
+          cp -R "." "$out"
+        '';
+      } // localizedArgs //  (
+        if length lispDependencies == 0
+        then
+          { }
+        else
+          let
+            # This is a bit crazy but long story short I’m using string contexts
+            # as a set datatype, and their string concatenation as the union
+            # operation. It’s horrible and it fits this use case perfectly.
+            shallow = l.foldr s.addContextFrom CL_SOURCE_REGISTRY lispDependencies;
+            recursive = s.concatStrings ([ shallow ] ++ (map (rpipe [getLispDeps emptyCopyWithContext]) lispDependencies));
+          in
+            {
+              # It looks like this is instantiated for every single derivation
+              # which is /technically/ unnecessary--you could get away with only
+              # doing this for derivations that actually get built--but to be
+              # frank it doesn’t matter a lot. N.B.: Appended to the empty string
+              # recursive.
+              # TODO: Don’t override existing CL_SOURCE_REGISTRY.
+              CL_SOURCE_REGISTRY = recursive + (joinContext ":" recursive);
+            }));
+
+  # Get a context-less string representing this source derivation, come what
+  # come may.
+  srcDrv = src: drvStrWithoutContext (
+    if b.isPath src
+    # Purely a developer ergonomics feature. Don’t rely on this for published
+    # libs. It breaks pure eval.
+    then b.path { path = src; }
+    else src);
+
+  # Derivation for a (set of) system(s) which must be directly loadable from the
+  # given source by ASDF. It’s ok for a single source to specify multiple
+  # systems. If different systems have different (lisp) dependencies, you can
+  # specify multiple copies of this same derivation with different
+  # lispDependency properties, as long as they all reference the exact same src
+  # derivation. This derivation will automatically deduplicate itself,
+  # recursively.
+  #
+  # This derivation can be used as a top-level derivation, or as a dependency in
+  # another lispDerivation. In the latter case, it will automatically inherit
+  # its parent’s dependency chain to determine which of the systems to build for
+  # this specific src. Example: cl-async with the same source could be asked to
+  # build either cl-async or cl-async-ssl; if both are included in the final
+  # build, this derivation will evaluate to exactly the same derivation for both
+  # separate invocations, ensuring only one copy of cl-async is included in the
+  # final derivation. Notably, this avoids confusing ASDF at load time because
+  # there is now only one, deterministic place to get the final cl-async code.
+  lispDerivation = {
+    # The system to extract from this source. Short-hand for lispSystems.
+    lispSystem ? null,
+    # All lisp systems provided by this package which are included externally
+    # and not internally. That is: systems which are /actually/ used in your
+    # app. E.g. cl-async defines (among others) cl-async-ssl: if you don’t use
+    # that, you don’t need to pass it here.
+    lispSystems ? null,
+    lispDependencies ? [],
+    src,
+    ...
+  } @ args:
+    # Mutually exclusive args but one is required. XOR.
+    assert (lispSystem == null) != (lispSystems == null);
+    let
+      lispSystems' = args.lispSystems or [ args.lispSystem ];
+      derivArgs = b.removeAttrs args [ "sourceToSystems" ];
+      mySrcDrv = srcDrv src;
+      myEntry = {
+        ${mySrcDrv} = {
+          systems = b.listToAttrs (map (name: { inherit name; value = true; }) lispSystems');
+          deps = b.listToAttrs (map (dep: { name = srcDrv dep.src; value = dep; }) lispDependencies);
+        };
+      };
+      allEntries = [ myEntry ] ++ map (dep: dep.sourceToSystems) lispDependencies;
+      # The entire map of all source derivations used in this entire dependency
+      # chain, to the systems used from those derivations. This solves the case
+      # where a source repo defines multiple systems, and you only want to use a
+      # subset.
+      #
+      # Entry :: { "systems" = { String => true }; "deps" = { Deriv => dep; }; }
+      # Map :: { String => Entry }
+      #
+      # The outer layer is the derivation path, the inner layer is an entry for
+      # every system name, the list of derivations is a list of dependencies.
+      sourceToSystems = args.sourceToSystems or (nestedUnion b.head 3 allEntries);
+      # Given a full sourceToSystems map, extract /all/ my dependencies from
+      # that map, removing any potential recursive dependencies.
+      allMyDeps = a.attrValues (a.filterAttrs (drv: dep: drv != mySrcDrv) sourceToSystems.${mySrcDrv}.deps);
+    in
+      lispDerivationForSystems (derivArgs // {
+        passthru = (args.passtrhu or {}) // {
+          # Allow overriding the map with which this deriv was built. This
+          # isn’t intended for overriding an existing map (when would you do
+          # that anyway; that arg is internal only); rather, this allows me to
+          # use any lispDerivation as both a top-level derivation
+          # (i.e. without any sourceToSystems arg), but also as a
+          # dependency. If Nix were greedy evaluated, this would make every
+          # dependency (recursively) first (spuriously) evaluate its entire
+          # dependency graph before discarding it all when it realises it’s
+          # being used as a dependency itself, but because of lazy evaluation,
+          # that should (!?) never happen.  Because this prop is removed from
+          # the final derivation, I don’t think we can use overrideAttrs for
+          # this.
+          overrideSystemsMap = sourceToSystems:
+            lispDerivation (args // { inherit sourceToSystems; });
+          # This is only called lazily on demand anyway
+          inherit sourceToSystems;
+        };
+        # Look, this is that override thing in action.
+        lispDependencies = map (dep: dep.overrideSystemsMap sourceToSystems) allMyDeps;
+        lisp = sbcl;
+        lispSystems = b.attrNames sourceToSystems.${mySrcDrv}.systems;
+      });
+
+  # If a single src derivation specifies multiple lisp systems, you can use this
+  # helper to define them.
+  lispMultiDerivation = args: a.mapAttrs (name: system:
+    let
+      namearg = a.optionalAttrs (! a.hasAttrByPath ["lispSystems"] system) { lispSystem = name; };
+    in
+      # Default system name is the derivation name in the containing ‘systems’
+      # attrset, but can be overridden if the Lisp name is incompatible with Nix
+      # identifiers.
+      lispDerivation ((b.removeAttrs args ["systems"]) // namearg // system)
+  ) args.systems;
+
+  lispPackages = callPackage ./packages.nix { };
+};
+in
+{
+  inherit (root) lispMultiDerivation lispDerivation sbcl;
+} // root.lispPackages
+
+# Copyright © 2022  Hraban Luyat
+#
+# This program is free software: you can redistribute it and/or modify
+# it under the terms of the GNU Affero General Public License as published
+# by the Free Software Foundation, version 3 of the License.
+#
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY; without even the implied warranty of
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+# GNU Affero General Public License for more details.
+#
+# You should have received a copy of the GNU Affero General Public License
+# along with this program.  If not, see <https://www.gnu.org/licenses/>.
diff --git a/pkgs/development/lisp-modules-lite/packages.nix b/pkgs/development/lisp-modules-lite/packages.nix
new file mode 100644
index 000000000000..b7f0b2d3d5d7
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/packages.nix
@@ -0,0 +1,251 @@
+{
+  lispDerivation,
+  lispMultiDerivation,
+  optionalKeys,
+  pkgs,
+  a, b, l, t, s,
+  ...
+}:
+
+let
+  # Utility function that just adds some lisp dependencies to an existing
+  # derivation.
+  lispify = lispDependencies: src:
+    lispDerivation ({
+      inherit lispDependencies src;
+      # Convention.
+      lispSystem = src.lispSystem or src.pname or src.name;
+    } // optionalKeys [ "pname" "name" "version" "CL_SOURCE_REGISTRY" ] src);
+
+  # A convention for attrsets: elements starting with _ are “private”. This is
+  # useful for declaring “helper values” in rec sets which can later be filtered
+  # out.
+  hidePrivateElements = a.filterAttrs (n: v: ! s.hasPrefix "_" n);
+in
+  hidePrivateElements rec {
+    alexandria = lispify [ ] (pkgs.fetchFromGitLab {
+      name = "alexandria";
+      domain = "gitlab.common-lisp.net";
+      owner = "alexandria";
+      repo = "alexandria";
+      rev = "v1.4";
+      sha256 = "sha256-1Hzxt65dZvgOFIljjjlSGgKYkj+YBLwJCACi5DZsKmQ=";
+    });
+
+    arrow-macros = lispify [ alexandria ] (pkgs.fetchFromGitHub {
+      name = "arrow-macros";
+      owner = "hipeta";
+      repo = "arrow-macros";
+      rev = "0.2.7";
+      sha256 = "sha256-r8zNLtBtk02xgz8oDM49sYs84SZya42GJaoHFnE/QZA=";
+    });
+
+    _babel = lispMultiDerivation {
+      name = "babel";
+
+      src = pkgs.fetchFromGitHub {
+        name = "babel-src";
+        owner = "cl-babel";
+        repo = "babel";
+        rev = "f892d0587c7f3a1e6c0899425921b48008c29ee3";
+        sha256 = "sha256-U2E8u3ZWgH9eG4SV/t9CE1dUpcthuQMXgno/W1Ow2RE=";
+      };
+
+      systems = {
+        babel = {
+          lispDependencies = [ alexandria trivial-features ];
+        };
+        babel-streams = {
+          lispDependencies = [ alexandria babel trivial-gray-streams ];
+        };
+      };
+    };
+
+    inherit (_babel) babel babel-streams;
+
+    bordeaux-threads = lispify [
+      alexandria
+      global-vars
+      trivial-features
+      trivial-garbage
+    ] (pkgs.fetchFromGitHub {
+      name = "bordeaux-threads";
+      owner = "sionescu";
+      repo = "bordeaux-threads";
+      rev = "v0.8.8";
+      sha256 = "sha256-5mauBDg13zJlYkbu5C30dCOIPBE95bVu2AiR8d0gJKY=";
+    });
+
+    _cffi = let version = "v0.24.1"; in lispMultiDerivation {
+      name = "cffi";
+      inherit version;
+      src = pkgs.fetchFromGitHub {
+        name = "cffi-src";
+        owner = "cffi";
+        repo = "cffi";
+        rev = version;
+        sha256 = "sha256-QzISoQ4JpLhnxnPlSgWYE0PbSionu+b7z2HR2EmNPp8=";
+      };
+      systems = {
+        cffi = {
+          lispDependencies = [ alexandria babel trivial-features ];
+        };
+        cffi-grovel = {
+          lispDependencies = [ alexandria cffi trivial-features ];
+          # cffi-grovel depends on cffi-toolchain. Just specifying it as an
+          # exported system works because cffi-toolchain is specified in this
+          # same source derivation.
+          lispSystems = [ "cffi-grovel" "cffi-toolchain" ];
+        };
+      };
+      # lisp-modules-new doesn’t specify this and somehow it works fine. Is
+      # there an accidental transitive dependency, there? Or how is this
+      # solved? Additionally, this only seems to be used by a pretty
+      # incidental make call, because the only rule that uses GCC just happens
+      # to be at the top, making it the default make target. Not sure if this
+      # is the ideal way to “build” this package.
+      # Note: Technically this will always be required because cffi-grovel
+      # depends on cffi bare, but it’s a good litmus test for the system.
+      buildInputs = systems: l.optional (b.elem "cffi" systems) pkgs.gcc;
+    };
+
+    inherit (_cffi) cffi cffi-grovel;
+
+    _cl-async = let
+      version = "909c691ec7a3bfe98bbec536ab55d7eac8990a81";
+    in
+      lispMultiDerivation {
+        name = "cl-async";
+        inherit version;
+
+        src = pkgs.fetchFromGitHub {
+          name = "cl-async-src";
+          owner = "orthecreedence";
+          repo = "cl-async";
+          rev = version;
+          sha256 = "sha256-lonRpqW51lrf0zpOstYq261m2UR1YMrgKR23kLBrhfY=";
+        };
+
+        systems = {
+          cl-async = {
+            name = "cl-async";
+            lispDependencies = [
+              babel
+              bordeaux-threads
+              cffi
+              cffi-grovel
+              cl-libuv
+              cl-ppcre
+              fast-io
+              static-vectors
+              trivial-features
+              trivial-gray-streams
+              vom
+            ];
+          };
+
+          cl-async-repl = {
+            name = "cl-async-repl";
+            lispDependencies = [ bordeaux-threads cl-async ];
+          };
+
+          cl-async-ssl = {
+            name = "cl-async-ssl";
+            lispDependencies = [ cffi cl-async vom ];
+          };
+        };
+      };
+
+    inherit (_cl-async) cl-async cl-async-repl cl-async-ssl;
+
+    cl-libuv = let
+      version = "ebe3e166d1b6608efdc575be55579a086356b3fc";
+    in
+      lispDerivation {
+        lispDependencies = [ alexandria cffi cffi-grovel ];
+        buildInputs = [ pkgs.libuv ];
+        lispSystem = "cl-libuv";
+        inherit version;
+        src = pkgs.fetchFromGitHub {
+          name = "cl-libuv-src";
+          owner = "orthecreedence";
+          repo = "cl-libuv";
+          rev = version;
+          sha256 = "sha256-sGN4sIM+yy7VXudzrU6jV/+DLEY12EOK69TXnh94rGU=";
+        };
+      };
+
+    cl-ppcre = lispify [ ] (pkgs.fetchFromGitHub {
+      name = "cl-ppcre";
+      owner = "edicl";
+      repo = "cl-ppcre";
+      rev = "v2.1.1";
+      sha256 = "sha256-UffzJ2i4wpkShxAJZA8tIILUbBZzbWlseezj2JLImzc=";
+    });
+
+    fast-io = let
+      deps = [
+        alexandria
+        static-vectors
+        trivial-gray-streams
+      ];
+    in
+      lispify deps (pkgs.fetchFromGitHub {
+        name = "fast-io";
+        owner = "rpav";
+        repo = "fast-io";
+        rev = "a4c5ad600425842e8b6233b1fa22610ffcd874c3";
+        sha256 = "sha256-YBTROnJyB8w3H+GDhlHI+6n7XvnyoGN+8lDh9ZQXAHI=";
+      });
+
+    global-vars = lispify [ ] (pkgs.fetchFromGitHub {
+      name = "global-vars";
+      owner = "lmj";
+      repo = "global-vars";
+      rev = "c749f32c9b606a1457daa47d59630708ac0c266e";
+      sha256 = "sha256-bXxeNNnFsGbgP/any8rR3xBvHE9Rb4foVfrdQRHroxo=";
+    });
+
+    # N.B.: Soon won’t depend on cffi-grovel
+    static-vectors = lispify [ alexandria cffi cffi-grovel ] (pkgs.fetchFromGitHub {
+      name = "static-vectors";
+      owner = "sionescu";
+      repo = "static-vectors";
+      rev = "v1.8.9";
+      sha256 = "sha256-3BGtfPZH4qJKrZ6tJxf18QMbkn4qEofD198qSIFQOB0=";
+    });
+
+    trivial-features = lispify [ ] (pkgs.fetchFromGitHub {
+      name = "trivial-features";
+      owner = "trivial-features";
+      repo = "trivial-features";
+      rev = "v1.0";
+      sha256 = "sha256-+Bp7YXl+Ys4/nkxNeE8D06uBwLJW7cJtpxF/+wNUWEs=";
+    });
+
+    trivial-garbage = lispify [ ] (pkgs.fetchFromGitHub {
+      name = "trivial-garbage";
+      owner = "trivial-garbage";
+      repo = "trivial-garbage";
+      rev = "v0.21";
+      sha256 = "sha256-NnF43ZB6ag+0RSgB43HMrkCRbJjqI955UOye51iUQgQ=";
+    });
+
+    trivial-gray-streams = lispify [ ] (pkgs.fetchFromGitHub {
+      name = "trivial-gray-streams";
+      owner = "trivial-gray-streams";
+      repo = "trivial-gray-streams";
+      rev = "2b3823edbc78a450db4891fd2b566ca0316a7876";
+      sha256 = "sha256-9vN74Gum7ihKSrCygC3hRLczNd15nNCWn5r60jjHN8I=";
+    });
+
+    vom = lispify [ ] (pkgs.fetchFromGitHub {
+      name = "vom";
+      owner = "orthecreedence";
+      repo = "vom";
+      rev = "1aeafeb5b74c53741b79497e0ef4acf85c92ff24";
+      sha256 = "sha256-nqVv41WDV5ncToM8UWchvWrp5rWCbNgzJV2ZI++dZhQ=";
+    });
+  }
+
+# TODO: More packages
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abeeb358e065..1670f69062bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23857,6 +23857,8 @@ with pkgs;
   # Alternative lisp-modules implementation
   lispPackages_new = recurseIntoAttrs (callPackage ../development/lisp-modules-new/lisp-packages.nix {});
 
+  # Lisp modules implementation without quicklisp nor pre-build step
+  lispPackagesLite = callPackage ../development/lisp-modules-lite {};
 
   ### DEVELOPMENT / PERL MODULES
 
