From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] Docs, ECL, extra packages
Date: Sun, 06 Nov 2022 13:11:37 +0000
Message-ID: <199851.patch.227e8b0ae4c0@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/227e8b0ae4c0e322a25449877fae5ea2a2b03593
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-lite/README.md  | 266 +++++++++++--
 .../development/lisp-modules-lite/default.nix |  79 ++--
 .../examples/test-all/default.nix             |  29 +-
 .../lisp-modules-lite/packages.nix            | 352 +++++++++++++++---
 4 files changed, 601 insertions(+), 125 deletions(-)

diff --git a/pkgs/development/lisp-modules-lite/README.md b/pkgs/development/lisp-modules-lite/README.md
index d85c13f0e544..efffdcee9212 100644
--- a/pkgs/development/lisp-modules-lite/README.md
+++ b/pkgs/development/lisp-modules-lite/README.md
@@ -1,32 +1,34 @@
 # Nix Packages Lite
 
-Nix-only implementation of a lispDerivation builder.
+Nix-only implementation of a lispDerivation builder, and registry of popular Common Lisp packages.
 
-Called Lite because it’s relatively low complexity (LoC and layers of indirection) compared to the other two lisp module implementations (no QuickLisp, no auto generation, only one lisp supported for now).
+This is an experiment to discover what a Lisp-in-Nix system would look like, if QuickLisp didn’t exist. I started with a `stdenv.mkDerivation` and worked my up from there.
 
-This is an experiment to discover what a Lisp-in-Nix system would look like, if QuickLisp didn’t exist. I started with a stdenv.mkDerivation and worked my up from there.
+## Features / Anti-features
 
-It draws on lisp-modules-new for inspiration in places.
+This project has two parts:
 
-## Features / Anti-features
+1. A lisp derivation builder in Nix ([`default.nix`](default.nix))
+2. A registry of the most commonly used Lisp packages ([`packages.nix`](packages.nix))
+
+Together, they offer a "batteries included" build environment for your Lisp project in Nix. This is the same functionality offered by other modules in `nixpkgs`, namely `lispPackages` and `lispPackagesNew`.
 
-What you think of this depends entirely on your point of view:
+The implementation details:
 
-- Leaves source repositories intact: no .asd file mangling, no inspection of lisp code, no parsing to extract package structure or dependencies
-- No QuickLisp (controversial)
 - Tight integration with ASDFv3:
   - tests defined using `test-op`
   - binary output using `:build-operation program-op`
   - regular .asd output (for libraries) by default
-  This convention is used by almost every existing major package.
-- No pre-build step to check-in .nix code: the .nix you see is everything you need
-- All packages are independently tracked, loaded from authoritative source, and can (must!) be independently updated
+  This convention is used by almost every existing major package (literally >99%)
+- No QuickLisp (Controversial! I know. See the chapter at the end for more info.)
+- All dependency info is manually entered in Nix. No inspection of .asd files, no QuickLisp metadata loaded, etc.
+- This project doesn’t touch the Lisp source code at all. No .asd file manging of any kind.
 - Supports multi-system source repositories (e.g. `cl-async` exports `cl-async`, `cl-async-ssl`, `cl-async-repl`) with different dependencies
-- Fully relies ASDFv3 for finding systems: no path or system name rewriting in code
+- Fully relies on ASDFv3 for finding systems: no path or system name rewriting in code
 - Automatic dependency resolution of all lisp modules
 - Automatic “deduplication” of lisp modules in dependency graph (i.e. any source derivation is only ever included once, and all systems for which it’s being loaded are passed in that one single call)
 
-The lack of a pre-build step here may sound like a “feature” but all that means is that the job of updating packages is left to humans. The pre-build step was just there to reuse the effort done by Zach in maintaining QuickLisp. Throwing that away means, sure, no pre-build step, but also no easy updating of all systems at the same time.
+The trade-off is in favour of robustness, at the cost of more human work in managing the Nix derivation definitions.
 
 ## Usage
 
@@ -36,19 +38,25 @@ This package (lisp-modules-lite) makes a distinction between Nix *derivations* a
 - **system**: A Common Lisp (actually an ASDF) concept. It is CL’s closest relative to e.g. a Python "package". Confusingly: Nix also has a concept of system, e.g. `x86_64-darwin`. It’s an OS+Architecture description. Because of that confusion, I try to call a Lisp system `lispSystem` in the code, instead of `system`.
 - **package**: Very confusing word which I avoid. It can mean “Lisp package” which is sort-of-but-not-really close to “namespaces” in other languages, or it can mean a Nix derivation. Don’t use this word.
 
+See the [`examples`](examples) directory for demonstrations on how to use this builder.
+
+### 1 Nix derivation, many Lisp systems
+
+A crucial, defining feature of this implementation is that there is only ever *one single Nix derivation per Lisp source code project*. This means *there is **no** 1↔1 relationship between Lisp systems and Nix derivations*: if a single piece of code defines multiple systems (as many do; `trivia`, `cl-async`, `babel`, ...) they all still result in a single Nix derivation that exports all of them.
+
 ### Single derivation
 
-See the `examples` directory for demonstrations on how to use this builder.
+Does your project expose only one Lisp system? You want the simple `lispDerivation` helper function:
 
 ```nix
 { pkgs ? import <nixpkgs> {} }:
 
-with pkgs.lispPackagesLite:
+with pkgs.lispPackagesLite;
 
 lispDerivation {
   lispSystem = "my-system";
   lispDependencies = [ alexandria arrow-macros ];
-  src = ./.;
+  src = pkgs.lib.cleanSource ./.;
 }
 ```
 
@@ -57,25 +65,32 @@ If your package defines multiple systems that you want to export, you can define
 ```nix
 { pkgs ? import <nixpkgs> {} }:
 
-with pkgs.lispPackagesLite:
+with pkgs.lispPackagesLite;
 
 lispDerivation {
   lispSystems = [ "foo-a" "foo-b" ];
   lispDependencies = [ alexandria arrow-macros ];
-  src = ./.;
+  src = pkgs.lib.cleanSource ./.;
 }
 ```
 
+Example for when that makes sense: the `prove` package (a testing framework) used to be called `cl-test-more`. Prove now has two .asd files: `prove.asd` and `cl-test-more.asd`, a compatibility layer. ASDF will only load that file if you tell it explicitly to build `cl-test-more`. Otherwise, it won’t even know to look for it.
+
+Example for when you *don’t* need this: if your main system includes various "private" systems from the same repo explicitly, e.g. via `:depends-on`, you don’t need to tell ASDF about it. It will automatically start looking for them in the current directory. Again, this feature is only useful for “public” systems which are not referenced by the main system. You don’t need it for your `foo-utils.asd` or `foo-test.asd`: just reference them in your `foo.asd` as usual and they will be found.
+
 ### Multi-derivation
 
-If your systems have different dependencies you can either:
+Does your Lisp project expose multiple separate, different systems, each with different functionality and (in particular) different dependencies?
+
+You have two options:
+
 - "just include all of them" in a single derivation (easiest solution of course), or
 - specify separate systems entirely:
 
 ```nix
 { pkgs ? import <nixpkgs> {} }:
 
-with pkgs.lispPackagesLite:
+with pkgs.lispPackagesLite;
 
 lispMultiDerivation {
   systems = {
@@ -88,26 +103,143 @@ lispMultiDerivation {
       lispDependencies = [ foo-b fiveam ];
     };
   };
-  src = ./.;
+  src = pkgs.lib.cleanSource ./.;
 }
 ```
 
 Note:
-- The system name is automatically derived from the attribute key name in the `systems` set
-- You can override it using a `lispSystem` key, as per
-- You can omit `lispDependencies` entirely if you have none
-- You can include other systems defined in the same block, as long as there is no circular dependency chain
+- This evaluates to an attrset with one entry for each system defined in the `systems` set.
+- The system name is automatically derived from the attribute key name in the `systems` set.
+- You can override it using a `lispSystem` key, as per.
+- You can omit `lispDependencies` entirely if you have none.
+- You can include other systems defined in the same block, as long as there is no circular dependency chain.
 - This is only useful if your separate systems have different lispDependencies. If they don’t, just create a regular `lispDerivation` with `lispSystems = [ "foo-a" "foo-b" ]`.
+- You don’t need this for your “internal” packages (see similar note in the previous chapter).
+- This is only worth it if the different systems have different dependencies. I use this heavily in [`packages.nix`](packages.nix), because those are libraries and they’re intended for inclusion by other projects. For them, being light-weight matters. But for a personal project, I recommend keeping it all in a single `lispDerivation` and merging all dependencies into a single `lispDependencies`. Far easier.
+
+If this is a dependency in your own project, you’ll want to use it as follows:
+
+foo.nix:
+```nix
+{ pkgs ? import <nixpkgs> {} }:
+
+with pkgs.lispPackagesLite;
+
+lispMultiDerivation {
+  systems = {
+    foo = {};
+    foo-b = {
+      lispDependencies = [ alexandria ];
+    };
+    foo-c = {
+      lispSystem = "foo/c";
+      lispDependencies = [ foo-b fiveam ];
+    };
+  };
+  src = pkgs.lib.cleanSource ./.;
+}
+```
+
+bar.nix:
+
+```nix
+{
+  pkgs ? import <nixpkgs> {},
+  foo ? import ./foo { inherit pkgs; }
+}:
+
+with pkgs.lispPackagesLite;
+
+lispDerivation {
+  lispSystem = "bar";
+  src = pkgs.lib.cleanSource ./.;
+  lispDependencies = [ foo.foo-b ];
+}
+```
+
+For real-world examples, peruse [`packages.nix`](packages.nix).
+
+### Use in your existing project
+
+The above snippets assume your entire `<nixpkgs>` is my feature branch, which isn’t realistic nor practical. Here’s a way you can *actually* start using this lisp packages module, today:
+
+```nix
+{ pkgs ? import <nixpkgs> {} }:
+
+with rec {
+  hPkgsSrc = pkgs.fetchFromGitHub {
+    owner = "hraban";
+    repo = "nixpkgs";
+    # Put the latest revision of the github.com/hraban/nixpkgs
+    # feat/lisp-packages-lite branch here
+    rev = "0000000000000000000000000000000000000000";
+    # Enter the hash suggested by nix-build on error
+    sha256 = "";
+  };
+  lispPackagesLite = (import hPkgsSrc {}).lispPackagesLite.override {
+    inherit pkgs;
+  };
+};
+
+with lispPackagesLite;
+
+lispMultiDerivation {
+  ... # same
+}
+```
+
+This fetches a specific copy of my feature branch, loads only the `lispPackagesLite` module, and makes sure it integrates with your existing `<nixpkgs>` channel.
+
+You would have to manually update both the revision and sha256 explicitly, when changes happen to this feature branch. If (God forbid) you want future proofing, please fork the repo--I could delete or garbage collect my copy.
+
+### Setting custom Lisp
+
+By default this package uses SBCL, but you can use any Lisp you want. Pass a supported Lisp derivation as the `lisp` argument to override.
+
+Example:
+
+```nix
+{ pkgs ? import <nixpkgs> {} }:
+
+with rec {
+  lispPackagesLite = pkgs.lispPackagesLite.override {
+    lisp = pkgs.ecl;
+  };
+};
+
+...
+```
+
+The supported lisps are:
+
+- SBCL (default)
+- ECL
+
+You can use any other lisp by passing a function which gets a filename, and returns a shell invocation that executes that file and then quits.
+
+Example for clisp:
+
+```nix
+{ pkgs ? import <nixpkgs> {} }:
+
+with rec {
+  lispPackagesLite = pkgs.lispPackagesLite.override {
+    lisp = f: "${pkgs.clisp}/bin/clisp ${f}";
+  };
+};
+
+...
+```
 
 ## Output: binary vs .fasl files
 
-Is your program itself intended to be used as a dependency? Then you don’t need to do anything special: pre-compiled .fasls will be left next to each .lisp file, and you can include your derivation itself as a `lispDependencies` entry for another lisp dervation.
+Is your program itself intended to be used as a dependency? Then you don’t need to do anything special: pre-compiled .fasls will be left next to each .lisp file, and you can include your derivation itself as a `lispDependencies` entry for another lisp derivation.
 
-Do you want to output a single executable, instead? This is natively supported by ASDF, so you can leverage that. See [best practices][best practices] to configure ASDF. You can use a custom `installPhase` to only copy out the resulting binary to your `$out`, if you want to avoid the build noise. See the `make-binary` example in this project.
+Do you want to output a single executable, instead? This is natively supported by ASDF, so you can leverage that. See [ASDF best practices][ASDF best practices] to configure ASDF. You can use a custom `installPhase` to only copy out the resulting binary to your `$out`, if you want to avoid the build noise. See the [`make-binary`](examples/make-binary) example in this project.
 
 ## Testing
 
-Make sure your ASDF defines tests as per the standard ASDF conventions, see [best practices][best practices].
+Make sure your ASDF defines tests as per the standard ASDF conventions, see [ASDF best practices][ASDF best practices].
 
 To enable a derivation’s checks, get its `enableCheck` property:
 
@@ -117,23 +249,63 @@ $ nix-build -A alexandria.enableCheck
 
 This isn’t quite as elegant as `overrideAttrs (_: { doCheck = true; } )`, mostly because my Nix-fu isn’t at that level yet. WIP.
 
+To test all packages, see [examples/test-all](examples/test-all).
+
 ## TODO
 
 ### Important
 
-- Get all packages’ tests passing
-- More packages (sub-todo: specify which packages are must-haves)
 - Don't clobber existing `buildPhase` etc.
-- Other lisps (currently hard-coded to SBCL)
+- Tool to fetch updates from all packages
 
 ### Nice-to-have
 
+- Get all remaining packages’ tests passing.
 - An example showing fasl-only building, no binary
 - Complete the list of "standard mkDerivation args" (dontUnpack, ...)
 - Don’t use `CL_SOURCE_REGISTRY` but use source map files?
 - Don’t clobber existing `CL_SOURCE_REGISTRY`
 - Document how to overwrite a package
-- Using that: in the test-all, can we "inject" a check=true version of every package into the entire chain? Instead of building every package in test mode separately, but have each of them depend on non-checking packages?
+- Using that: in the test-all, can we "inject" a check=true version of every package into the entire chain? Instead of building every package in test mode separately, but have each of them depend on non-checking packages? Should we, even?
+- Fix binary building with ECL
+- More lisps
+- Test on Linux
+- integrate with borg? First: decide if this belongs in nixpkgs at all.
+- Learn about scopes and see how they apply
+
+I’m sure scopes are relevant. They must be the solution to overriding a single package.
+
+### TODO: Fetching updates from source packages
+
+The most important next step is a tool to assist in keeping the repositories up-to-date.
+
+My plan:
+
+Build the following automation:
+
+1. Use Nix to build a file with all packages’ source locations (long story short: recursively descend into `.src` until it `hasAttr "gitRepoUrl"`).
+2. Create a CL program that ingests that file, fetches every package, compares to current version checked, uses heuristics to determine upgradability (raw hash vs tag, master vs main, etc)
+3. For all that need updating, automatically insert in packages.nix
+4. Automatically nix-build just their source derivations and include the SHA256.
+
+At this point you’d have an updated packages.nix and the user would need to:
+
+1. Run [`test-all.nix`](examples/test-all) to check for regressions (todo: simplify that UX)
+2. Fix any issues, e.g. changed dependencies (or worse if you’re unlucky).
+3. Commit and PR
+
+### Decisions to make about future direction
+
+- Flakes? How much, if any support? All-in? Is it the future or a parallel universe?
+- Should this be part of nixpkgs or stand-alone? I think nixpkgs: this is, itself, a collection of packages, and the point is to democratize Common Lisp’s package management. I have a feeling that’s the point of projects that do belong in nixpkgs, but I’m not certain--I also heard something about a departure from the nixpkgs channel in the brave new world of flakes, so TBD. I certainly don’t want this to end up under another BDFL’s auspice.
+
+## Comparison to `lisp-modules` and `lisp-modules-new`
+
+The crucial difference with both: No QuickLisp. This is an ideological difference rather than a material one, to an end user.
+
+Concretely, the other two module systems are far more mature and ready for use. This project only supports two lisps (barely) and is in dire need of reliable testing on non-darwin platforms.
+
+I have very little knowledge of `lisp-modules`, tbh I should have spent more time reading it, first, but I got drawn into building this thing and before I realised I had reimplemented it, it was too late. Sorry.
 
 ## Motivation
 
@@ -141,8 +313,12 @@ Common Lisp (ASDFv3) and the common Nix derivation idiom are fundamentally at od
 
 Let's say you have a project that defines multiple systems. What do you build?
 
-- every possible derivation? Problem: you might not /want/ to build certain subsystems at all, particularly if both (the final project doesn’t need them) AND (they can’t be built on your particular system).
-- only one possible derivation? Problem: aside from getting into the ugly weeds of "which derivations does this package actually export vs which are just internal" (see e.g. cl-async, with cl-async-ssl (external) and cl-async-util (internal)), the real problem is when one single repository defines multiple systems in one .asd file (again see cl-async), you could end up loading e.g. cl-async-util from the derivation that only pre-compiled cl-async-base, and Lisp will say, "Ok this directory DOES define cl-async-util, it just hasn’t pre-compiled it yet, so let me just do that right now!", try to write in the /nix/store, and fail. There is no sane way out of this post-facto. I call this "the cl-async issue".
+- Every possible derivation? Problem: you might not /want/ to build certain subsystems at all, particularly if both:
+  1. the final project doesn’t need them, AND
+  2. they can’t be built on your particular system
+- Only one possible derivation? Problems:
+  1. (small problem) "Which derivations does this package actually export vs which are just internal?" See e.g. `cl-async`, with `cl-async-ssl` (external) and `cl-async-util` (internal)
+  2. (big problem) When one single repository defines multiple systems in one .asd file (again see `cl-async`), you could end up loading e.g. `cl-async-util` from the derivation that only pre-compiled `cl-async-base`, and ASDF will say, "Ok this directory DOES define cl-async-util, it just hasn’t pre-compiled it yet, so let me just do that right now!", try to write in the /nix/store, and fail. There is no sane way out of this post-facto. I call this "the cl-async issue".
 
 The other lisp module implementations are smart about which package defines which systems. Based on QuickLisp, they export only those systems which are actually external. Unfortunately this isn't fool proof (see "https://github.com/NixOS/nixpkgs/pull/196818").
 
@@ -152,14 +328,30 @@ The downside is a convoluted Nix implementation to figure out the actual depende
 
 ## Why not QuickLisp?
 
-QuickLisp and Nix solve the same problem: dependency management. The main benefit of QuickLisp for an end user is "just list your dependencies, and you're good to go": Nix offers the same.
+QuickLisp and Nix solve the same problem: dependency management. The main benefit of QuickLisp for an end user is “just list your dependencies, and you're good to go”; Nix offers the same.
 
 QuickLisp faces limitations that Nix doesn't need to worry about. Notably, it must be bootstrappable from pure Common Lisp without any dependencies. It has a low bus factor (basically just the one benevolent maintainer: Zach Beane). A discussion on this topic was held in 2016 on [Hacker News](https://news.ycombinator.com/item?id=13097333), and the comments ring just as true in 2022. Notably, someone laments the lack of alternative. I believe Nix can fill that gap.
 
-The other lisp modules leverage QuickLisp which helps bootstrap the list of packages and "known good versions", and updates. In this package, there are no special cases: every package must be included, managed and updated manually.
+The other lisp modules leverage QuickLisp which helps bootstrap the list of packages and “known good versions”, and updates. In this package, there are no special cases: every package must be included, managed and updated manually.
 
 But perhaps the most important reason to omit QL is “because there are already two other modules that rely on QL and I wanted to try it without.”
 
 ## Links
 
-[best practices]: https://github.com/fare/asdf/blob/master/doc/best_practices.md
+[ASDF best practices]: https://github.com/fare/asdf/blob/master/doc/best_practices.md
+
+## License
+
+Copyright © 2022  Hraban Luyat
+
+This program is free software: you can redistribute it and/or modify
+it under the terms of the GNU Affero General Public License as published
+by the Free Software Foundation, version 3 of the License.
+
+This program is distributed in the hope that it will be useful,
+but WITHOUT ANY WARRANTY; without even the implied warranty of
+MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+GNU Affero General Public License for more details.
+
+You should have received a copy of the GNU Affero General Public License
+along with this program.  If not, see <https://www.gnu.org/licenses/>.
diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
index 5177a684a9b1..32a5070b9162 100644
--- a/pkgs/development/lisp-modules-lite/default.nix
+++ b/pkgs/development/lisp-modules-lite/default.nix
@@ -12,7 +12,10 @@
 # You should have received a copy of the GNU Affero General Public License
 # along with this program.  If not, see <https://www.gnu.org/licenses/>.
 
-{ pkgs ? import ../../.. {} }:
+{
+  pkgs ? import ../../.. {},
+  lisp ? pkgs.sbcl
+}:
 
 with pkgs.lib;
 
@@ -45,9 +48,6 @@ let root = rec {
   # for casual access in regular derivations.
   drvStrWithoutContext = rpipe [ toString b.getContext attrNames l.head ];
 
-  # Am I overlooking something in the stdlib?
-  hasAttr = key: a.hasAttrByPath [ key ];
-
   # optionalKeys [ "a" "b" ] { a = 1; b = 2; c = 3; }
   # => { a = 1; b = 2; }
   # optionalKeys [ ] { a = 1; b = 2; c = 3; }
@@ -118,8 +118,19 @@ let root = rec {
     ${b.concatStringsSep "\n" (map (lisp-asdf-op op) systems)}
   '';
 
-  # TODO: Customizable lisp.
-  sbcl = file: ''"${pkgs.sbcl}/bin/sbcl" --script "${file}"'';
+  # Internal convention for lisp: a function which takes a file and returns a
+  # shell invocation calling that file, then exiting. External API: same, but
+  # you can also just pass a derivation instead and it is converted, if
+  # recognized. E.g. lisp = pkgs.sbcl.
+  callLisp = lisp:
+    if b.isFunction lisp
+    then lisp
+    else
+      assert isDerivation lisp;
+      {
+        sbcl = file: ''"${lisp}/bin/sbcl" --script "${file}"'';
+        ecl = file: ''"${lisp}/bin/ecl" --shell "${file}"'';
+      }.${lisp.pname};
 
   # Get a context-less string representing this source derivation, come what
   # come may.
@@ -130,7 +141,7 @@ let root = rec {
     then b.path { path = src; }
     else src);
 
-  isLispDeriv = hasAttr "lispSystems";
+  isLispDeriv = x: x ? lispSystems;
 
   # Get the derivation path of the original source code of this derivation,
   # recursively passing through derivations until we hit an actual source
@@ -139,7 +150,7 @@ let root = rec {
   # {} .. ? Doesn’t sound like it. We’re phasing out the entire
   # behind-the-scenes .src rewriting so I think we can leave off the recursion
   # here.
-  srcPath = drv: if hasAttr "src" drv && isLispDeriv drv
+  srcPath = drv: if drv ? src && isLispDeriv drv
                  then srcPath drv.src
                  else derivPath drv;
 
@@ -149,8 +160,6 @@ let root = rec {
   # managed) systems map they end up passing the same list of systems to this
   # function, and it ends up resolving to the same derivation.
   lispDerivation = {
-    # The lisp to use to build this
-    lisp ? sbcl,
     # The system(s) defined by this derivation
     lispSystem ? null,
     lispSystems ? null,
@@ -213,7 +222,7 @@ let root = rec {
       # pre-parsing-dependency-tracking quagmire. It’s not unusual with -test
       # derivations. This graph is solved by incrementally including the
       # dependent systems in the parent derivations, and rebuilding them
-      # all. So, with an arrow indicating the ‘src’:
+      # all. So, with an arrow indicating the lispDependencies:
       #
       # [foo-a & foo-b & foo-c] -> bar -> [foo-b & foo-c] -> zim -> foo-c
       #
@@ -238,7 +247,6 @@ let root = rec {
       # with foo-b and foo-c; not on two copies of foo, one with b & c, one with
       # just c.
 
-
       mySrc = srcPath src;
       lispDependencies' = lispDependencies ++ (optionals doCheck lispCheckDependencies);
       # Always order dependencies deterministically.
@@ -276,7 +284,7 @@ let root = rec {
      lispSystems' = normaliseStrings lispSystemsArg;
       # Clean out the arguments to this function which aren’t deriv props. Leave
       # in the systems because it’s a useful and harmless prop.
-      derivArgs = removeAttrs args ["lispDependencies" "lispCheckDependencies" "lisp" "lispSystem" "_lispDeduplicateMyself"];
+      derivArgs = removeAttrs args ["lispDependencies" "lispCheckDependencies" "lispSystem" "_lispDeduplicateMyself"];
       pname = "${b.concatStringsSep "_" lispSystems'}";
 
       # Add here all "standard" derivation args which we want to make system
@@ -294,6 +302,17 @@ let root = rec {
         "patches"
       ];
       localizedArgs = a.mapAttrs (_: callIfFunc lispSystems') (optionalKeys stdArgs args);
+
+      # Secret arg to track how we were originally invoked by the end user. This
+      # only matters for tests: for regular builds, you want to ‘make’
+      # everything, but for tests you specifically really only want to test the
+      # specific system that was originally requested. This matters because
+      # tracking test dependencies can become tricky. Don’t forget that merging
+      # transitively dependent lisp systems for the same source repository into
+      # a single derivation is only really a convenience feature to help marry
+      # Nix and ASDF; it is not in fact something that the user necessarily
+      # cares about.
+      _lispOrigSystems = args._lispOrigSystems or lispSystems';
       me = pkgs.stdenv.mkDerivation (derivArgs // {
         inherit pname;
         lispSystems = lispSystems';
@@ -308,11 +327,6 @@ let root = rec {
             # function must not evaluate any properties that cause any recursive
             # properties to be evaluated. This only works because Nix is lazily
             # evaluated.
-            assert
-              # This isn’t actually ever used yet.
-              if (hasAttr "lisp" args) && (hasAttr "lisp" other)
-              then args.lisp == other.lisp
-              else true;
             # Not technically necessary but it makes for slightly cleaner API.
             assert isLispDeriv other;
             assert mySrc == srcPath other;
@@ -329,10 +343,18 @@ let root = rec {
             in
               # Only build a new one if it improves on both existing
               # derivations.
-              if newDoCheck == doCheck && newLispSystems == lispSystems'
+              if newDoCheck == other.doCheck && newLispSystems == other.lispSystems
+              then other.overrideAttrs (_: { inherit _lispOrigSystems; })
+              # N.B.: Only propagate ME if I have equal doCheck to other. This
+              # is subtly different from newDoCheck == doCheck. It solves the
+              # problem where a doCheck = true depends (transitively) on itself
+              # with doCheck false: that should /not/ be deduplicated, because
+              # some dependency in the middle clearly depends on me (with
+              # doCheck = false), so if I deduplicate I will end up re-building
+              # my non-test files here, which will cause a rebuild in that
+              # already-built-dependency.
+              else if doCheck == other.doCheck && newLispSystems == lispSystems'
               then me
-              else if newDoCheck == other.doCheck && newLispSystems == other.lispSystems
-              then other
               else
                 # Patches are removed because I assume the source to already have
                 # been patched by now. For it is myself.
@@ -341,6 +363,7 @@ let root = rec {
                   # contains all its own recursive self-dependencies and doesn’t
                   # need any more deduplication.
                   _lispDeduplicateMyself = false;
+                  inherit _lispOrigSystems;
                   lispDependencies = l.unique (lispDependencies ++ other.args.lispDependencies or []);
                   lispCheckDependencies = l.unique (lispCheckDependencies ++ other.args.lispCheckDependencies or []);
                   doCheck = newDoCheck;
@@ -376,7 +399,7 @@ let root = rec {
           # Import current package from PWD
           export CL_SOURCE_REGISTRY="$PWD''${CL_SOURCE_REGISTRY:+:$CL_SOURCE_REGISTRY}"
           env | grep CL_SOURCE_REGISTRY
-          ${lisp (asdfOpScript lispBuildOp pname lispSystems')}
+          ${callLisp lisp (asdfOpScript lispBuildOp pname lispSystems')}
         '';
         installPhase = ''
           cp -R "." "$out"
@@ -384,7 +407,8 @@ let root = rec {
         checkPhase = ''
           # Import current package from PWD
           export CL_SOURCE_REGISTRY="$PWD''${CL_SOURCE_REGISTRY:+:$CL_SOURCE_REGISTRY}"
-          ${lisp (asdfOpScript "test-system" pname lispSystems')}
+          ${callLisp lisp (asdfOpScript lispBuildOp pname lispSystems')}
+          ${callLisp lisp (asdfOpScript "test-system" pname _lispOrigSystems)}
         '';
       } // localizedArgs // (a.optionalAttrs (length allDepsDerivs > 0) {
         # It looks like this is instantiated for every single derivation
@@ -398,7 +422,7 @@ let root = rec {
     in
       # If I depend on myself in any way, first flatten me and all my transitive
       # dependent copies of me into one big union derivation.
-      if _lispDeduplicateMyself && hasAttr mySrc allDepsIncMyself
+      if _lispDeduplicateMyself && allDepsIncMyself ? ${mySrc}
       then me.merge allDepsIncMyself.${mySrc}
       else me;
 
@@ -406,7 +430,7 @@ let root = rec {
   # helper to define them.
   lispMultiDerivation = args: a.mapAttrs (name: system:
     let
-      namearg = a.optionalAttrs (! hasAttr "lispSystems" system) { lispSystem = name; };
+      namearg = a.optionalAttrs (! system ? lispSystems) { lispSystem = name; };
     in
       # Default system name is the derivation name in the containing ‘systems’
       # attrset, but can be overridden if the Lisp name is incompatible with Nix
@@ -421,7 +445,6 @@ in
   inherit (root)
     lispDerivation
     lispMultiDerivation
-    lispPackages
-    sbcl;
-    # Also include the packages top level for convenience
+    lispPackages;
+  # Also include the packages top level for convenience
 } // root.lispPackages
diff --git a/pkgs/development/lisp-modules-lite/examples/test-all/default.nix b/pkgs/development/lisp-modules-lite/examples/test-all/default.nix
index e9535da34827..923e3bf6de08 100644
--- a/pkgs/development/lisp-modules-lite/examples/test-all/default.nix
+++ b/pkgs/development/lisp-modules-lite/examples/test-all/default.nix
@@ -1,4 +1,7 @@
-{ pkgs ? import ../../../../.. {} }:
+{
+  pkgs ? import ../../../../.. {},
+  skip ? [ ]
+}:
 
 # To test all packages:
 #
@@ -7,8 +10,28 @@
 # To test only one package, e.g. alexandria:
 #
 #     nix-build -A alexandria
+#
+# To test all packages that aren’t marked as explicitly failing (iow: this is
+# how you should really use this, in CI, as a regression test):
+#
+#     nix-build -E 'import ./. { skip = (import ./. {}).failingTests; }'
 
 pkgs.lib.pipe pkgs.lispPackagesLite.lispPackages [
-  (pkgs.lib.attrsets.filterAttrs (n: pkgs.lib.attrsets.isDerivation))
+  (pkgs.lib.attrsets.filterAttrs (n: v:
+    (pkgs.lib.attrsets.isDerivation v) && !(builtins.elem n skip)
+  ))
   (builtins.mapAttrs (k: v: v.enableCheck))
-]
+] // {
+  # These checks are currently failing. This array can be passed directly as an
+  # argument to this file’s skip param, and all resulting tests should
+  # pass. Let’s try to get this to zero!
+  failingTests = [
+    "fare-quasiquote"
+    "lack"
+    "lack-request"
+    "lift"
+    "log4cl"
+    "trivial-backtrace"
+    "try"
+  ];
+}
diff --git a/pkgs/development/lisp-modules-lite/packages.nix b/pkgs/development/lisp-modules-lite/packages.nix
index b4ea67512075..fabdf58546df 100644
--- a/pkgs/development/lisp-modules-lite/packages.nix
+++ b/pkgs/development/lisp-modules-lite/packages.nix
@@ -42,6 +42,26 @@ let
 
 in
   rec {
+    inherit (lispMultiDerivation {
+      src = pkgs.fetchFromGitHub {
+        name = "3bmd-src";
+        owner = "3b";
+        repo = "3bmd";
+        rev = "125c92389ded253a506ff394eb2c0dab3fc78acc";
+        sha256 = "sha256-mbb9dWDDp+wJYDj59QsyZv7ZTsc83cxqba34Xp9mApM=";
+      };
+      systems = {
+        _3bmd = {
+          lispSystem = "3bmd";
+          lispDependencies = [ alexandria esrap split-sequence ];
+        };
+        _3bmd-ext-code-blocks = {
+          lispSystem = "3bmd-ext-code-blocks";
+          lispDependencies = [ _3bmd alexandria colorize split-sequence ];
+        };
+      };
+    }) _3bmd _3bmd-ext-code-blocks;
+
     alexandria = lispify [ ] (pkgs.fetchFromGitLab {
       name = "alexandria-src";
       domain = "gitlab.common-lisp.net";
@@ -133,28 +153,18 @@ in
       };
     }) babel babel-streams;
 
-    bordeaux-threads = let
-      version = "v0.8.8";
-    in
-      lispDerivation {
-        lispDependencies = [
-          alexandria
-          global-vars
-          trivial-features
-          trivial-garbage
-        ];
-        lispCheckDependencies = [ fiveam ];
-        buildInputs = [ pkgs.libuv ];
-        lispSystem = "bordeaux-threads";
-        inherit version;
-        src = pkgs.fetchFromGitHub {
-          name = "bordeaux-threads-src";
-          owner = "sionescu";
-          repo = "bordeaux-threads";
-          rev = version;
-          sha256 = "sha256-5mauBDg13zJlYkbu5C30dCOIPBE95bVu2AiR8d0gJKY=";
-        };
-      };
+    blackbird = lispDerivation {
+      lispSystem = "blackbird";
+      src = pkgs.fetchFromGitHub {
+        name = "blackbird-src";
+        repo = "blackbird";
+        owner = "orthecreedence";
+        rev = "abe3696e1a128bd082fb5d3e211f33d8feb25bc8";
+        sha256 = "sha256-VBmXHK6TKNcYbCdIhVSP08E0blGVJCL9N/VPNQ5JDuQ=";
+      };
+      lispDependencies = [ vom ];
+      lispCheckDependencies = [ cl-async fiveam ];
+    };
 
     inherit (
       let version = "v0.24.1"; in lispMultiDerivation {
@@ -320,6 +330,45 @@ in
         lispCheckDependencies = [ ptester kmrcl ];
       };
 
+    cl-change-case = lispDerivation {
+      lispSystem = "cl-change-case";
+      src = pkgs.fetchFromGitHub {
+        name = "cl-change-case-src";
+        repo = "cl-change-case";
+        owner = "rudolfochrist";
+        rev = "0.2.0";
+        sha256 = "sha256-mPRkekxFg3t6hcWkPE0TDGgj9mh/ymISDr2h+mJQAmI=";
+      };
+      lispDependencies = [
+        cl-ppcre
+        cl-ppcre-unicode
+      ];
+      lispCheckDependencies = [ fiveam ];
+    };
+
+    bordeaux-threads = let
+      version = "v0.8.8";
+    in
+      lispDerivation {
+        lispDependencies = [
+          alexandria
+          global-vars
+          trivial-features
+          trivial-garbage
+        ];
+        lispCheckDependencies = [ fiveam ];
+        buildInputs = [ pkgs.libuv ];
+        lispSystem = "bordeaux-threads";
+        inherit version;
+        src = pkgs.fetchFromGitHub {
+          name = "bordeaux-threads-src";
+          owner = "sionescu";
+          repo = "bordeaux-threads";
+          rev = version;
+          sha256 = "sha256-5mauBDg13zJlYkbu5C30dCOIPBE95bVu2AiR8d0gJKY=";
+        };
+      };
+
     cl-colors = lispDerivation {
       lispSystem = "cl-colors";
       lispCheckDependencies = [ lift ];
@@ -466,11 +515,10 @@ in
       ];
     };
 
-    cl-ppcre = let
+    inherit (let
       version = "v2.1.1";
     in
-      lispDerivation {
-        lispSystem = "cl-ppcre";
+      lispMultiDerivation {
         inherit version;
         src = pkgs.fetchFromGitHub {
           name = "cl-ppcre-src";
@@ -479,8 +527,16 @@ in
           rev = version;
           sha256 = "sha256-UffzJ2i4wpkShxAJZA8tIILUbBZzbWlseezj2JLImzc=";
         };
-        lispCheckDependencies = [ flexi-streams ];
-      };
+        systems = {
+          cl-ppcre = {
+            lispCheckDependencies = [ flexi-streams ];
+          };
+          cl-ppcre-unicode = {
+            lispDependencies = [ cl-ppcre cl-unicode ];
+            lispCheckDependencies = [ flexi-streams ];
+          };
+        };
+      }) cl-ppcre cl-ppcre-unicode;
 
     cl-speedy-queue = lispify [ ] (pkgs.fetchFromGitHub {
       name = "cl-speedy-queue-src";
@@ -632,6 +688,14 @@ in
         sha256 = "sha256-5Pud/s5LywqrY+EjDG2iCtuuildTzfDmVYzqhnJ5iyQ=";
       });
 
+    colorize = lispify [ alexandria html-encode split-sequence ] (pkgs.fetchFromGitHub {
+      name = "colorize-src";
+      repo = "colorize";
+      owner = "kingcons";
+      rev = "ea676b584e0899cec82f21a9e6871172fe3c0eb5";
+      sha256 = "sha256-ibMfRqzw8Q28UrAdm4/AIS866rk5Qud2HLl+puIkr90=";
+    });
+
     dexador = lispDerivation {
       lispSystem = "dexador";
       src = pkgs.fetchFromGitHub {
@@ -719,6 +783,19 @@ in
       sha256 = "sha256-E9p5yKay3nyGWxmOeQTpfA51B2X+EUD+9yd1S+um1Kk=";
     });
 
+    esrap = lispDerivation {
+      lispSystem = "esrap";
+      src = pkgs.fetchFromGitHub {
+        name = "esrap-src";
+        owner = "scymtym";
+        repo = "esrap";
+        rev = "7588b430ad7c52f91a119b4b1c9a549d584b7064";
+        sha256 = "sha256-C0GiTyRna9BMIMy1/XdMZAkhjpLaoAEF1+ps97xQyMY=";
+      };
+      lispDependencies = [ alexandria trivial-with-current-source-form ];
+      lispCheckDependencies = [ fiveam ];
+    };
+
     fast-http = lispDerivation {
       src = pkgs.fetchFromGitHub {
         name = "fast-http-src";
@@ -779,29 +856,41 @@ in
       systems = {
         fare-quasiquote = {
           lispDependencies = [ fare-utils ];
-          lispCheckDependencies = [ fare-quasiquote-extras hu_dwim_stefil optima ];
+          lispCheckDependencies = [
+            fare-quasiquote-extras
+            hu_dwim_stefil
+            optima
+          ];
         };
         fare-quasiquote-extras = {
-          lispDependencies = [ fare-quasiquote-readtable trivia-quasiquote ];
-          # This needs a better solution. How do we deal with multi-system but
-          # single-test-system derivs?
-          lispCheckDependencies = [ hu_dwim_stefil ];
+          lispDependencies = [
+            fare-quasiquote-optima
+            fare-quasiquote-readtable
+          ];
+        };
+        fare-quasiquote-optima = {
+          lispDependencies = [
+            trivia-quasiquote
+          ];
         };
         fare-quasiquote-readtable = {
           lispDependencies = [ fare-quasiquote named-readtables ];
-          lispCheckDependencies = [ hu_dwim_stefil ];
         };
       };
-    }) fare-quasiquote fare-quasiquote-extras fare-quasiquote-readtable;
+    }) fare-quasiquote
+       fare-quasiquote-extras
+       fare-quasiquote-optima
+       fare-quasiquote-readtable;
 
     fare-utils = lispDerivation {
       lispSystem = "fare-utils";
+      # While the PR to fix the test .asd is pending, point at my fork
       src = pkgs.fetchFromGitHub {
         name = "fare-utils-src";
-        owner = "fare";
+        owner = "hraban";
         repo = "fare-utils";
-        rev = "1a4f345d7911b403d07a5f300e6006ce3efa4047";
-        sha256 = "sha256-CTCYiXb5uy+QQBhkkDJEowax41rly677BSfLfpHX9vk=";
+        rev = "8bf19331fc541e4fb40b55ae9747d774eb427828";
+        sha256 = "sha256-Eye1XJUNWhptVlkukrwVmYL9dKpyrn8PJEdMDPntYzw=";
       };
       lispCheckDependencies = [ hu_dwim_stefil ];
     };
@@ -834,6 +923,14 @@ in
       lispDependencies = [ documentation-utils ];
     };
 
+    fset = lispify [ misc-extensions mt19937 named-readtables ] (pkgs.fetchFromGitHub {
+      name = "fset-src";
+      owner = "slburson";
+      repo = "fset";
+      rev = "69c209e6eb15187da04f70ece3f800a6e3cc8639";
+      sha256 = "sha256-XqPr1MK8rZvz+f+cumVoX/RynfMhsJnXhrSBxZQqSJQ=";
+    });
+
     global-vars = lispify [ ] (pkgs.fetchFromGitHub {
       name = "global-vars-src";
       owner = "lmj";
@@ -842,6 +939,16 @@ in
       sha256 = "sha256-bXxeNNnFsGbgP/any8rR3xBvHE9Rb4foVfrdQRHroxo=";
     });
 
+    html-encode = let
+      version = "1.2";
+    in
+      lispify [ ] (pkgs.fetchzip {
+        pname = "html-encode-src";
+        inherit version;
+        url = "http://beta.quicklisp.org/orphans/html-encode-1.2.tgz";
+        sha256 = "sha256-qw2CstJIDteQC4N1eQEsD9+HRm1i9GP/XjjIZXtZr/k=";
+      });
+
     http-body = lispDerivation {
       lispSystem = "http-body";
       src = pkgs.fetchFromGitHub {
@@ -929,20 +1036,25 @@ in
       lispCheckDependencies = [ fiveam ];
     };
 
-    inferior-shell = lispify [
-      alexandria
-      fare-utils
-      fare-quasiquote-extras
-      fare-mop
-      trivia
-      trivia-quasiquote
-    ] (pkgs.fetchFromGitHub {
-      name = "inferior-shell-src";
-      owner = "fare";
-      repo = "inferior-shell";
-      rev = "15c2d04a7398db965ea1c3ba2d49efa7c851f2c2";
-      sha256 = "sha256-lUj2tqRhmXWwgK3Qio1U+9vNhcJingN57USW+f8ZHQs=";
-    });
+    inferior-shell = lispDerivation {
+      lispSystem = "inferior-shell";
+      lispDependencies = [
+        alexandria
+        fare-utils
+        fare-quasiquote-extras
+        fare-mop
+        trivia
+        trivia-quasiquote
+      ];
+      lispCheckDependencies = [ hu_dwim_stefil ];
+      src = pkgs.fetchFromGitHub {
+        name = "inferior-shell-src";
+        owner = "fare";
+        repo = "inferior-shell";
+        rev = "15c2d04a7398db965ea1c3ba2d49efa7c851f2c2";
+        sha256 = "sha256-lUj2tqRhmXWwgK3Qio1U+9vNhcJingN57USW+f8ZHQs=";
+      };
+    };
 
     introspect-environment = lispDerivation {
       lispSystem = "introspect-environment";
@@ -1046,6 +1158,7 @@ in
         systems = {
           lack = {
             lispDependencies = [ lack-util ];
+            lispCheckDependencies = [ clack prove ];
           };
 
           lack-middleware-backtrace = {
@@ -1069,14 +1182,35 @@ in
             ];
           };
 
+          # stand-alone project used as a dependency of help systems
+          lack-test = {
+            lispDependencies = [
+              bordeaux-threads
+              clack
+              clack-handler-hunchentoot
+              dexador
+              flexi-streams
+              http-body
+              ironclad
+              rove
+              usocket
+            ];
+          };
+
           lack-util = {
             lispDependencies =
-              pkgs.lib.optional pkgs.hostPlatform.isWindows ironclad
-              ++ pkgs.lib.optional (! pkgs.hostPlatform.isWindows) cl-isaac;
+              if pkgs.hostPlatform.isWindows
+              then [ ironclad ]
+              else [ cl-isaac ];
+            lispCheckDependencies = [ lack-test prove ];
           };
         };
       }
-    ) lack lack-middleware-backtrace lack-request lack-util;
+    ) lack
+      lack-middleware-backtrace
+      lack-request
+      lack-test
+      lack-util;
 
     legion = lispDerivation {
       lispSystem = "legion";
@@ -1152,7 +1286,7 @@ in
         sha256 = "sha256-JUL1C029kOrlOO6RW3n82kDhMY3KNiwPsrvrOTjhU1Y=";
       };
       lispDependencies = [ bordeaux-threads ];
-      lispCheckDependencies = [ hu_dwim_stefil ];
+      lispCheckDependencies = [ stefil ];
     };
 
     lquery = lispDerivation {
@@ -1176,6 +1310,18 @@ in
       sha256 = "sha256-BY+ui/h01KrJ5VdsUfQBQvAaxJm00oo+An5YmM21QLw=";
     });
 
+    metabang-bind = lispDerivation {
+      lispSystem = "metabang-bind";
+      src = pkgs.fetchFromGitHub {
+        name = "metabang-bind-src";
+        owner = "gwkkwg";
+        repo = "metabang-bind";
+        rev = "9ab6e64a30261df109549d21ee7940df87db66bb";
+        sha256 = "sha256-ed01iQytK5lp41aBBGa5bKB5S90BKgF6G5wgIMWlARk=";
+      };
+      lispCheckDependencies = [ lift ];
+    };
+
     mgl-pax = lispDerivation {
       lispSystem = "mgl-pax";
       src = pkgs.fetchFromGitHub {
@@ -1187,9 +1333,38 @@ in
       };
       lispDependencies = [ named-readtables pythonic-string-reader ];
       # This package is more complicated than this suggests
-      lispCheckDependencies = [ try ];
+      lispCheckDependencies = [
+        # mgl-pax/document
+        _3bmd
+        _3bmd-ext-code-blocks
+        colorize
+        md5
+        try
+        # mgl-pax/navigate
+        swank
+        # mgl-pax/transcribe
+        alexandria
+      ];
     };
 
+    misc-extensions = lispify [ ] (pkgs.fetchFromGitLab {
+      name = "misc-extensions-src";
+      domain = "gitlab.common-lisp.net";
+      owner = "misc-extensions";
+      repo = "devel";
+      rev = "101c05112bf2f1e1bbf527396822d2f50ca6327a";
+      sha256 = "sha256-YHt/r4deJnsr4oRTiDiTnNRkBYy0OKu7pfFjcC5x5T8=";
+    });
+
+    mt19937 = lispify [ ] (pkgs.fetchFromGitLab {
+      name = "mt19937-src";
+      domain = "gitlab.common-lisp.net";
+      owner = "nyxt";
+      repo = "mt19937";
+      rev = "831284f0c7fbda54ddfd135eee1e80afad7cc16e";
+      sha256 = "sha256-j3YzNAJODcJR4nsp7Myl1K7889Kg3ojMAuYwZq3WAkA=";
+    });
+
     named-readtables = lispDerivation {
       lispSystem = "named-readtables";
       src = pkgs.fetchFromGitHub {
@@ -1379,6 +1554,37 @@ in
       lispCheckDependencies = [ fiveam ];
     };
 
+    stefil = lispify [
+      alexandria
+      iterate
+      metabang-bind
+      swank
+    ] (pkgs.fetchFromGitLab {
+      domain = "gitlab.common-lisp.net";
+      name = "stefil-src";
+      owner = "stefil";
+      repo = "stefil";
+      rev = "0398548ec95dceb50fc2c2c03e5fb0ce49b86c7a";
+      sha256 = "sha256-kLKFBG6ZD3cRQAHoLAgxqp2fd9XaY/9DcvB/LTAxHy8=";
+    });
+
+    str = lispDerivation {
+      lispSystem = "str";
+      src = pkgs.fetchFromGitHub {
+        name = "str-src";
+        repo = "cl-str";
+        owner = "vindarel";
+        rev = "0.19";
+        sha256 = "sha256-aSAsXx30wFbBFIHjZioiKpZ/UAX7HsQJdYYfC6VQ38s=";
+      };
+      lispDependencies = [
+        cl-change-case
+        cl-ppcre
+        cl-ppcre-unicode
+      ];
+      lispCheckDependencies = [ prove ];
+    };
+
     swank = lispDerivation {
       lispSystem = "swank";
       # The Swank Lisp system is bundled with SLIME
@@ -1411,11 +1617,30 @@ in
           ];
           lispCheckDependencies = [
             fiveam
+            optima
+            trivia-cffi
+            trivia-fset
             trivia-ppcre
             trivia-quasiquote
           ];
         };
 
+        trivia-cffi = {
+          lispSystem = "trivia.cffi";
+          lispDependencies = [
+            cffi
+            trivia-trivial
+          ];
+        };
+
+        trivia-fset = {
+          lispSystem = "trivia.fset";
+          lispDependencies = [
+            fset
+            trivia-trivial
+          ];
+        };
+
         trivia-ppcre = {
           lispSystem = "trivia.ppcre";
           lispDependencies = [
@@ -1442,7 +1667,12 @@ in
           ];
         };
       };
-    }) trivia trivia-ppcre trivia-quasiquote trivia-trivial;
+    }) trivia
+       trivia-cffi
+       trivia-fset
+       trivia-ppcre
+       trivia-quasiquote
+       trivia-trivial;
 
     trivial-backtrace = lispify [ lift ] (pkgs.fetchFromGitLab {
       name = "trivial-backtrace-src";
@@ -1549,6 +1779,14 @@ in
       sha256 = "sha256-Wg8g/aQHNyiQpMnrgK0Olyzi3RaoC0yDL97Ctb5f7z8=";
     });
 
+    trivial-with-current-source-form = lispify [ alexandria ] (pkgs.fetchFromGitHub {
+      name = "trivial-with-current-source-form-src";
+      owner = "scymtym";
+      repo = "trivial-with-current-source-form";
+      rev = "3898e09f8047ef89113df265574ae8de8afa31ac";
+      sha256 = "sha256-IKJOyJYqGBx0b6Oomddvb+2K6q4W508s3xnplleMJIQ=";
+    });
+
     try = lispify [ alexandria closer-mop ieee-floats mgl-pax trivial-gray-streams ] (pkgs.fetchFromGitHub {
       owner = "melisgl";
       repo = "try";
