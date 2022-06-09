From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescript: build from source
Date: Thu, 09 Jun 2022 07:15:08 +0000
Message-ID: <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998/commits/29ce14389a8cc8f1495869108427102ab0ec1d37
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../purescript/purescript/default.nix         | 84 +++++++++----------
 .../purescript/purescript/generate.sh         | 15 ++++
 .../purescript/generated/bower-json.nix       | 19 +++++
 .../generated/language-javascript.nix         | 20 +++++
 .../purescript/purescript/generated/lens.nix  | 41 +++++++++
 .../purescript/generated/memory.nix           | 17 ++++
 .../purescript/generated/process.nix          | 14 ++++
 .../purescript/generated/purescript.nix       | 73 ++++++++++++++++
 .../purescript/generated/semialign.nix        | 15 ++++
 .../purescript/generated/vector.nix           | 19 +++++
 .../purescript/generated/witherable.nix       | 24 ++++++
 .../compilers/purescript/purescript/update.sh | 43 ----------
 12 files changed, 297 insertions(+), 87 deletions(-)
 create mode 100755 pkgs/development/compilers/purescript/purescript/generate.sh
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/bower-json.nix
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/language-javascript.nix
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/lens.nix
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/memory.nix
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/process.nix
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/purescript.nix
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/semialign.nix
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/vector.nix
 create mode 100644 pkgs/development/compilers/purescript/purescript/generated/witherable.nix
 delete mode 100755 pkgs/development/compilers/purescript/purescript/update.sh

diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
index 46d74309660a..d6f31a76b542 100644
--- a/pkgs/development/compilers/purescript/purescript/default.nix
+++ b/pkgs/development/compilers/purescript/purescript/default.nix
@@ -1,57 +1,53 @@
-{ stdenv, pkgs, fetchurl, zlib, gmp, lib }:
+{ stdenv
+, pkgs
+, lib
 
-# from justinwoo/easy-purescript-nix
-# https://github.com/justinwoo/easy-purescript-nix/blob/d383972c82620a712ead4033db14110497bc2c9c/purs.nix
+# set to true for a much smaller closure (2 builds instead of 121) at
+# the expense of risky version-constraint jailbreaking
+, useJailbreak ? false
+}:
 
-let
-  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
-
-  patchelf = libPath :
-    if stdenv.isDarwin
-      then ""
-      else
-        ''
-          chmod u+w $PURS
-          patchelf --interpreter ${dynamic-linker} --set-rpath ${libPath} $PURS
-          chmod u-w $PURS
-        '';
+# purescript requires GHC 8.10.7
+(pkgs.haskell.packages.ghc8107.override {
+  overrides = final: prev: {
+    # bower-json 1.0.0.1 requires the use of aeson 1.5.6.0
+    aeson = final.aeson_1_5_6_0;
+    purescript =
+      let purescript = (final.callPackage generated/purescript.nix { });
+      in if !useJailbreak
+         then
+           # purescript hardwires process==1.6.13.1, whereas
+           # hackage2nix-main.yml sets process==1.6.13.2 as part of
+           # the "core" which apparently are unaffected by override.
+           pkgs.haskell.lib.compose.allowInconsistentDependencies
+             purescript
+         else (pkgs.haskell.lib.compose.doJailbreak purescript)
+           .override {
+             bower-json = final.callPackage generated/bower-json.nix { };
+           };
+  } // lib.optionalAttrs (!useJailbreak) {
+    language-javascript = final.callPackage generated/language-javascript.nix { };
+    process = final.callPackage generated/process.nix { };
+    semialign = final.callPackage generated/semialign.nix { };
+    bower-json = final.callPackage generated/bower-json.nix { };
+    witherable = final.callPackage generated/witherable.nix { };
+    vector = pkgs.haskell.lib.compose.dontCheck (final.callPackage generated/vector.nix { });
+    lens = pkgs.haskell.lib.compose.dontCheck (final.callPackage generated/lens.nix { });
+    memory = final.callPackage generated/memory.nix { };
+  };
 
-in stdenv.mkDerivation rec {
+}).purescript.overrideAttrs (_: {
   pname = "purescript";
   version = "0.15.2";
 
-  # These hashes can be updated automatically by running the ./update.sh script.
-  src =
-    if stdenv.isDarwin
-    then
-    fetchurl {
-      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/macos.tar.gz";
-      sha256 = "06fsq9ynfvfqn3ac5jxdj81lmzd6bh84p7jz5qib31h27iy5aq4h";
-    }
-    else
-    fetchurl {
-      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/linux64.tar.gz";
-      sha256 = "1p37k6briczw6gvw04idkx734ms1swgrx9sl4hi6xwvxkfp1nm0m";
-    };
-
-
-  buildInputs = [ zlib gmp ];
-  libPath = lib.makeLibraryPath buildInputs;
-  dontStrip = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
+  postInstall = ''
     PURS="$out/bin/purs"
-
-    install -D -m555 -T purs $PURS
-    ${patchelf libPath}
-
     mkdir -p $out/share/bash-completion/completions
     $PURS --bash-completion-script $PURS > $out/share/bash-completion/completions/purs-completion.bash
   '';
 
   passthru = {
-    updateScript = ./update.sh;
+    updateScript = ./generate.sh;
     tests = {
       minimal-module = pkgs.callPackage ./test-minimal-module {};
     };
@@ -62,8 +58,8 @@ in stdenv.mkDerivation rec {
     homepage = "https://www.purescript.org/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ justinwoo mbbx6spp cdepillabout ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
     mainProgram = "purs";
     changelog = "https://github.com/purescript/purescript/releases/tag/v${version}";
+    sourceProvenance = [ ];
   };
-}
+})
diff --git a/pkgs/development/compilers/purescript/purescript/generate.sh b/pkgs/development/compilers/purescript/purescript/generate.sh
new file mode 100755
index 000000000000..7f84195c7fd1
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generate.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p cabal2nix
+
+set -x
+set -eo pipefail
+
+cabal2nix cabal://bower-json-1.0.0.1 > generated/bower-json.nix
+cabal2nix cabal://language-javascript-0.7.0.0 > generated/language-javascript.nix
+cabal2nix https://hackage.haskell.org/package/lens-4.19.2/revision/6.cabal > generated/lens.nix
+cabal2nix cabal://memory-0.15.0 > generated/memory.nix
+cabal2nix cabal://semialign-1.1.0.1 > generated/semialign.nix
+cabal2nix cabal://vector-0.12.3.1 > generated/vector.nix
+cabal2nix cabal://witherable-0.4.1 > generated/witherable.nix
+cabal2nix --revision v0.15.2 https://github.com/purescript/purescript > generated/purescript.nix
+
diff --git a/pkgs/development/compilers/purescript/purescript/generated/bower-json.nix b/pkgs/development/compilers/purescript/purescript/generated/bower-json.nix
new file mode 100644
index 000000000000..4654b0477625
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/bower-json.nix
@@ -0,0 +1,19 @@
+{ mkDerivation, aeson, aeson-better-errors, base, bytestring
+, deepseq, ghc-prim, lib, mtl, scientific, tasty, tasty-hunit, text
+, transformers, unordered-containers, vector
+}:
+mkDerivation {
+  pname = "bower-json";
+  version = "1.0.0.1";
+  sha256 = "7aa954e2b1bf79307db710c158108bd9ddb45b333ca96072cdbfaf96c77b7e73";
+  libraryHaskellDepends = [
+    aeson aeson-better-errors base bytestring deepseq ghc-prim mtl
+    scientific text transformers unordered-containers vector
+  ];
+  testHaskellDepends = [
+    aeson base bytestring tasty tasty-hunit text unordered-containers
+  ];
+  homepage = "https://github.com/hdgarrood/bower-json";
+  description = "Read bower.json from Haskell";
+  license = lib.licenses.mit;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/generated/language-javascript.nix b/pkgs/development/compilers/purescript/purescript/generated/language-javascript.nix
new file mode 100644
index 000000000000..590cfbbfcb4e
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/language-javascript.nix
@@ -0,0 +1,20 @@
+{ mkDerivation, alex, array, base, blaze-builder, bytestring, Cabal
+, containers, happy, hspec, lib, mtl, QuickCheck, text, utf8-light
+, utf8-string
+}:
+mkDerivation {
+  pname = "language-javascript";
+  version = "0.7.0.0";
+  sha256 = "d39e80675c40529574ee93c2bdec1a86497da7a53f39c7d174c30b27e7c57795";
+  libraryHaskellDepends = [
+    array base blaze-builder bytestring containers mtl text utf8-string
+  ];
+  libraryToolDepends = [ alex happy ];
+  testHaskellDepends = [
+    array base blaze-builder bytestring Cabal containers hspec mtl
+    QuickCheck utf8-light utf8-string
+  ];
+  homepage = "https://github.com/erikd/language-javascript";
+  description = "Parser for JavaScript";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/generated/lens.nix b/pkgs/development/compilers/purescript/purescript/generated/lens.nix
new file mode 100644
index 000000000000..1ea142b7f0a3
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/lens.nix
@@ -0,0 +1,41 @@
+{ mkDerivation, array, base, base-compat, base-orphans, bifunctors
+, bytestring, Cabal, cabal-doctest, call-stack, comonad, containers
+, contravariant, criterion, deepseq, directory, distributive
+, doctest, exceptions, filepath, free, generic-deriving, ghc-prim
+, hashable, HUnit, kan-extensions, lib, mtl, nats, parallel
+, profunctors, QuickCheck, reflection, semigroupoids, semigroups
+, simple-reflect, tagged, template-haskell, test-framework
+, test-framework-hunit, test-framework-quickcheck2, text
+, th-abstraction, transformers, transformers-compat
+, unordered-containers, vector
+}:
+mkDerivation {
+  pname = "lens";
+  version = "4.19.2";
+  sha256 = "0fy2vr5r11cc6ana8m2swqgs3zals4kims55vd6119bi76p5iy2j";
+  revision = "6";
+  editedCabalFile = "1k08my9rh1il3ibiyhljxkgndfgk143pn5a6nyzjnckw3la09myl";
+  setupHaskellDepends = [ base Cabal cabal-doctest filepath ];
+  libraryHaskellDepends = [
+    array base base-orphans bifunctors bytestring call-stack comonad
+    containers contravariant distributive exceptions filepath free
+    ghc-prim hashable kan-extensions mtl parallel profunctors
+    reflection semigroupoids tagged template-haskell text
+    th-abstraction transformers transformers-compat
+    unordered-containers vector
+  ];
+  testHaskellDepends = [
+    base bytestring containers deepseq directory doctest filepath
+    generic-deriving HUnit mtl nats parallel QuickCheck semigroups
+    simple-reflect test-framework test-framework-hunit
+    test-framework-quickcheck2 text transformers unordered-containers
+    vector
+  ];
+  benchmarkHaskellDepends = [
+    base base-compat bytestring comonad containers criterion deepseq
+    generic-deriving transformers unordered-containers vector
+  ];
+  homepage = "http://github.com/ekmett/lens/";
+  description = "Lenses, Folds and Traversals";
+  license = lib.licenses.bsd2;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/generated/memory.nix b/pkgs/development/compilers/purescript/purescript/generated/memory.nix
new file mode 100644
index 000000000000..e8305f764cf8
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/memory.nix
@@ -0,0 +1,17 @@
+{ mkDerivation, base, basement, bytestring, deepseq, foundation
+, ghc-prim, lib
+}:
+mkDerivation {
+  pname = "memory";
+  version = "0.15.0";
+  sha256 = "e3ff892c1a94708954d0bb2c4f4ab81bc0f505352d95095319c462db1aeb3529";
+  revision = "2";
+  editedCabalFile = "0fd40y5byy4cq4x6m66zxadxbw96gzswplgfyvdqnjlasq28xw68";
+  libraryHaskellDepends = [
+    base basement bytestring deepseq ghc-prim
+  ];
+  testHaskellDepends = [ base basement bytestring foundation ];
+  homepage = "https://github.com/vincenthz/hs-memory";
+  description = "memory and related abstraction stuff";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/generated/process.nix b/pkgs/development/compilers/purescript/purescript/generated/process.nix
new file mode 100644
index 000000000000..0ef569b1e229
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/process.nix
@@ -0,0 +1,14 @@
+{ mkDerivation, base, bytestring, deepseq, directory, filepath, lib
+, unix
+}:
+mkDerivation {
+  pname = "process";
+  version = "1.6.13.1";
+  sha256 = "475a4ac288822c7d4ba6ed33641c941e1209165ededfb675be859394d5556aba";
+  revision = "1";
+  editedCabalFile = "0lyki037px8ikiw282l8a774n5fxa9lbbcw12dvjvxrzk5y8pfy8";
+  libraryHaskellDepends = [ base deepseq directory filepath unix ];
+  testHaskellDepends = [ base bytestring directory ];
+  description = "Process libraries";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/generated/purescript.nix b/pkgs/development/compilers/purescript/purescript/generated/purescript.nix
new file mode 100644
index 000000000000..eb6c10970e59
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/purescript.nix
@@ -0,0 +1,73 @@
+{ mkDerivation, aeson, aeson-better-errors, aeson-pretty
+, ansi-terminal, ansi-wl-pprint, array, base, base-compat
+, blaze-html, bower-json, boxes, bytestring, Cabal, cborg
+, cheapskate, clock, containers, cryptonite, data-ordlist, deepseq
+, directory, dlist, edit-distance, exceptions, fetchgit, file-embed
+, filepath, fsnotify, generic-random, gitrev, Glob, happy
+, haskeline, hspec, hspec-discover, http-types, HUnit
+, language-javascript, lens, lib, lifted-async, lifted-base, memory
+, monad-control, monad-logger, monoidal-containers, mtl, network
+, newtype, optparse-applicative, parallel, parsec, pattern-arrows
+, process, protolude, QuickCheck, regex-base, regex-tdfa, safe
+, scientific, semialign, semigroups, serialise, sourcemap, split
+, stm, stringsearch, syb, text, these, time, transformers
+, transformers-base, transformers-compat, unordered-containers
+, utf8-string, vector
+}:
+mkDerivation {
+  pname = "purescript";
+  version = "0.15.2";
+  src = fetchgit {
+    url = "https://github.com/purescript/purescript";
+    sha256 = "0zqjk9khc05ld67qzqdv87c5i5hz77x1fy9pjvxja4m7mwx5rhg7";
+    rev = "493867a9981526db771d1c4f6163296a1d497e23";
+    fetchSubmodules = true;
+  };
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    aeson aeson-better-errors aeson-pretty ansi-terminal array base
+    base-compat blaze-html bower-json boxes bytestring Cabal cborg
+    cheapskate clock containers cryptonite data-ordlist deepseq
+    directory dlist edit-distance file-embed filepath fsnotify Glob
+    haskeline language-javascript lens lifted-async lifted-base memory
+    monad-control monad-logger monoidal-containers mtl parallel parsec
+    pattern-arrows process protolude regex-tdfa safe scientific
+    semialign semigroups serialise sourcemap split stm stringsearch syb
+    text these time transformers transformers-base transformers-compat
+    unordered-containers utf8-string vector
+  ];
+  libraryToolDepends = [ happy ];
+  executableHaskellDepends = [
+    aeson aeson-better-errors aeson-pretty ansi-terminal ansi-wl-pprint
+    array base base-compat blaze-html bower-json boxes bytestring Cabal
+    cborg cheapskate clock containers cryptonite data-ordlist deepseq
+    directory dlist edit-distance exceptions file-embed filepath
+    fsnotify gitrev Glob haskeline http-types language-javascript lens
+    lifted-async lifted-base memory monad-control monad-logger
+    monoidal-containers mtl network optparse-applicative parallel
+    parsec pattern-arrows process protolude regex-tdfa safe scientific
+    semialign semigroups serialise sourcemap split stm stringsearch syb
+    text these time transformers transformers-base transformers-compat
+    unordered-containers utf8-string vector
+  ];
+  executableToolDepends = [ happy ];
+  testHaskellDepends = [
+    aeson aeson-better-errors aeson-pretty ansi-terminal array base
+    base-compat blaze-html bower-json boxes bytestring Cabal cborg
+    cheapskate clock containers cryptonite data-ordlist deepseq
+    directory dlist edit-distance file-embed filepath fsnotify
+    generic-random Glob haskeline hspec HUnit language-javascript lens
+    lifted-async lifted-base memory monad-control monad-logger
+    monoidal-containers mtl newtype parallel parsec pattern-arrows
+    process protolude QuickCheck regex-base regex-tdfa safe scientific
+    semialign semigroups serialise sourcemap split stm stringsearch syb
+    text these time transformers transformers-base transformers-compat
+    unordered-containers utf8-string vector
+  ];
+  testToolDepends = [ happy hspec-discover ];
+  doCheck = false;
+  homepage = "http://www.purescript.org/";
+  description = "PureScript Programming Language Compiler";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/generated/semialign.nix b/pkgs/development/compilers/purescript/purescript/generated/semialign.nix
new file mode 100644
index 000000000000..1bf935cc830a
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/semialign.nix
@@ -0,0 +1,15 @@
+{ mkDerivation, base, containers, hashable, lib, semigroupoids
+, tagged, these, transformers, unordered-containers, vector
+}:
+mkDerivation {
+  pname = "semialign";
+  version = "1.1.0.1";
+  sha256 = "9810bddff641bf7446a1939e5f337e368f894d06e3995a536704b3e16b241a87";
+  libraryHaskellDepends = [
+    base containers hashable semigroupoids tagged these transformers
+    unordered-containers vector
+  ];
+  homepage = "https://github.com/isomorphism/these";
+  description = "Align and Zip type-classes from the common Semialign ancestor";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/generated/vector.nix b/pkgs/development/compilers/purescript/purescript/generated/vector.nix
new file mode 100644
index 000000000000..91308d20fa5f
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/vector.nix
@@ -0,0 +1,19 @@
+{ mkDerivation, base, base-orphans, deepseq, doctest, ghc-prim
+, HUnit, lib, primitive, QuickCheck, random, tasty, tasty-hunit
+, tasty-quickcheck, template-haskell, transformers
+}:
+mkDerivation {
+  pname = "vector";
+  version = "0.12.3.1";
+  sha256 = "fb4a53c02bd4d7fdf155c0604da9a5bb0f3b3bfce5d9960aea11c2ae235b9f35";
+  revision = "2";
+  editedCabalFile = "0gkzrqcx5fymkxm92gy47qj0spj79ygv1vn7kfzdg7nn284x1yzz";
+  libraryHaskellDepends = [ base deepseq ghc-prim primitive ];
+  testHaskellDepends = [
+    base base-orphans doctest HUnit primitive QuickCheck random tasty
+    tasty-hunit tasty-quickcheck template-haskell transformers
+  ];
+  homepage = "https://github.com/haskell/vector";
+  description = "Efficient Arrays";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/generated/witherable.nix b/pkgs/development/compilers/purescript/purescript/generated/witherable.nix
new file mode 100644
index 000000000000..79a8b63fc099
--- /dev/null
+++ b/pkgs/development/compilers/purescript/purescript/generated/witherable.nix
@@ -0,0 +1,24 @@
+{ mkDerivation, base, base-orphans, containers, hashable
+, indexed-traversable, indexed-traversable-instances, lib
+, QuickCheck, quickcheck-instances, tasty, tasty-quickcheck
+, transformers, unordered-containers, vector
+}:
+mkDerivation {
+  pname = "witherable";
+  version = "0.4.1";
+  sha256 = "0b153f0632af584bb43b97627d2d512e054ac30f3b5b3de1d842a9d6006e42ca";
+  revision = "1";
+  editedCabalFile = "02l2gbcab7w72hqlbs1ikylgb1970a0iyrikn847nncivbzrc3gj";
+  libraryHaskellDepends = [
+    base base-orphans containers hashable indexed-traversable
+    indexed-traversable-instances transformers unordered-containers
+    vector
+  ];
+  testHaskellDepends = [
+    base containers hashable QuickCheck quickcheck-instances tasty
+    tasty-quickcheck transformers unordered-containers vector
+  ];
+  homepage = "https://github.com/fumieval/witherable";
+  description = "filterable traversable";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/purescript/purescript/update.sh b/pkgs/development/compilers/purescript/purescript/update.sh
deleted file mode 100755
index 1dfb4607affb..000000000000
--- a/pkgs/development/compilers/purescript/purescript/update.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq -I nixpkgs=.
-#
-# This script will update the purescript derivation to the latest version.
-
-set -eo pipefail
-
-# This is the directory of this update.sh script.
-script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
-
-purescript_derivation_file="${script_dir}/default.nix"
-
-# This is the current revision of PureScript in Nixpkgs.
-old_version="$(sed -En 's/.*\bversion = "(.*?)".*/\1/p' "$purescript_derivation_file")"
-
-# This is the latest release version of PureScript on GitHub.
-new_version=$(curl --silent "https://api.github.com/repos/purescript/purescript/releases/latest" | jq '.tag_name' --raw-output | sed -e 's/v//')
-
-echo "Updating purescript from old version v${old_version} to new version v${new_version}."
-echo
-
-echo "Fetching both old and new release tarballs for Darwin and Linux in order to confirm hashes."
-echo
-old_linux_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${old_version}/linux64.tar.gz")"
-echo "v${old_version} linux tarball hash (current version): $old_linux_version_hash"
-new_linux_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${new_version}/linux64.tar.gz")"
-echo "v${new_version} linux tarball hash: $new_linux_version_hash"
-old_darwin_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${old_version}/macos.tar.gz")"
-echo "v${old_version} darwin tarball hash (current version): $old_darwin_version_hash"
-new_darwin_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${new_version}/macos.tar.gz")"
-echo "v${new_version} darwin tarball hash: $new_darwin_version_hash"
-echo
-
-echo "Replacing version and hashes in ${purescript_derivation_file}."
-sed -i -e "s/${old_linux_version_hash}/${new_linux_version_hash}/" "$purescript_derivation_file"
-sed -i -e "s/${old_darwin_version_hash}/${new_darwin_version_hash}/" "$purescript_derivation_file"
-sed -i -e "s/${old_version}/${new_version}/" "$purescript_derivation_file"
-echo
-
-echo "Finished.  Make sure you run the following commands to confirm PureScript builds correctly:"
-echo ' - `nix build -L -f ./. purescript`'
-echo ' - `nix build -L -f ./. purescript.passthru.tests.minimal-module`'
-echo ' - `sudo nix build -L -f ./. spago.passthru.tests --option sandbox relaxed`'
