From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/33] lib/tests/triples.nix: add gnu-config conformance test suite
Date: Wed, 31 May 2023 16:54:03 +0000
Message-ID: <235230.patch.2a244cd46673@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/2a244cd46673223f8f9f23aaa794b93b64f62ade
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds lib/tests/triples.nix, which exhaustively tests
that our platform triple parse-then-unparse round-trip agrees with
gnu-config for all inputs that it accepts (it may -- and does --
reject triples which `gnu-config` accepts).
---
 lib/systems/parse.nix |   8 +++
 lib/tests/release.nix |  12 ++++
 lib/tests/triples.nix | 157 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 177 insertions(+)
 create mode 100644 lib/tests/triples.nix

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 7e4815c7015a..b0fdf81e77c4 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -577,6 +577,14 @@ rec {
     else if kernel == "windows" then "${cpu}${optVendor}-mingw32"
     else "${cpu}${optVendor}-${kernel}${optExecFormat}${optAbi}";
 
+  # To "canonicalize" a triple is to parse it and then unparse (turn
+  # back into a string) it.
+  canonicalize = triple:
+    lib.pipe triple [
+      mkSystemFromString   # parse
+      tripleFromSystem     # unparse
+    ];
+
   ################################################################################
 
 }
diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 843180490bb2..43d8580c6921 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -8,6 +8,13 @@
 
 let
   lib = import ../.;
+
+  # This should be built once and kept in OfBorg's long-running
+  # store (not the ephemeral store which is `nix-store --init`ed
+  # below).  This is generating the *expected* test results, so it
+  # doesn't matter what version of Nix is used.
+  triples-expected = (import ./triples.nix).expected-output-from-gnu-config;
+
   testWithNix = nix:
     pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}" {
       buildInputs = [
@@ -60,6 +67,11 @@ let
       echo "Running lib/tests/systems.nix"
       [[ $(nix-instantiate --eval --strict lib/tests/systems.nix | tee /dev/stderr) == '[ ]' ]];
 
+      echo "Running lib/tests/triples.nix"
+      set -x
+      [[ $(nix-instantiate --eval --strict -E '(import ${../..}/lib/tests/triples.nix).tests ${triples-expected.outPath}' | tee /dev/stderr) == '[ ]' ]];
+      set +x
+
       mkdir $out
       echo success > $out/${nix.version}
     '';
diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
new file mode 100644
index 000000000000..83fa5cfe5241
--- /dev/null
+++ b/lib/tests/triples.nix
@@ -0,0 +1,157 @@
+# Run:
+# [nixpkgs]$ nix-build -o expected-output lib/tests/triples.nix -A expected-output-from-gnu-config
+# [nixpkgs]$ nix-instantiate --eval --strict -E '(import lib/tests/triples.nix).tests ./expected-output'
+# Expected output: [], or the failed cases
+# Two steps are required to avoid IFD.
+#
+# This file tests our triple-parser, but it needs access to `pkgs`
+# because `pkgs.gnu-config` is our source of truth for the
+# correctness of parsing.  This file does not test `pkgs`; it tests
+# `lib`.
+#
+# The tests below attempt to verify that parsing followed by
+# unparsing behaves the same way as `gnu-config`, except in the
+# rare and unusual cases where nixpkgs has carefully and
+# deliberately decided to diverge from it.
+#
+# We use `gnu-config` as our source of ground truth not because it
+# is elegant (it isn't) or sensible (it isn't), but because it:
+#
+# 1. has an executable (i.e. unambiguous) specification
+# 2. covers a superset of the systems on which nixpkgs could be useful
+# 3. is *not* under nixpkgs' control (bickering/drama avoidance)
+# 4. emanates from an organization (GNU) which understands that
+#    the taxonomy is not merely an implementation detail of one of
+#    their software products, and has demonstrated this
+#    understanding over an extended period of time (multiple
+#    decades).
+#
+
+let
+  lib  = import ../default.nix;
+  pkgs = import ../.. {};
+
+  inherit (lib.systems.parse) canonicalize;
+
+  filtered-triples = lib.pipe null [
+
+    # start with the lists of known possibilities for each field
+    (_: with lib.systems.parse; {
+      cpu    = cpuTypes;
+      vendor = vendors;
+      kernel = kernels;
+      abi    = abis;
+    })
+
+    # drop the structure; keep only the `name` attribute for each possibility
+    (builtins.mapAttrs (_: lib.mapAttrsToList (k: v: v.name or k)))
+
+    # generate every possible {cpu,vendor,kernel,abi} combination
+    lib.cartesianProductOfSets
+
+    # Then form a string triple for each of them
+    (map lib.systems.parse.tripleFromSkeleton)
+
+    # Filter out any triples for which nixpkgs throws while
+    # attempting to parse.  This makes the tests much faster since
+    # gnu-config needs to fork() a shell for each test case.  This is
+    # safe since it is okay for nixpkgs' set of acceptable triples to
+    # be a subset of gnu-config's set of acceptable triples.
+    (lib.filter (triple:
+      (builtins.tryEval (canonicalize triple))
+        .success))
+
+    #
+    # The following are triples which we have deliberately
+    # chosen to accept differently than gnu-config.  Entries here
+    # impose an ongoing burden on nixpkgs, so PRs which add new
+    # triples here should allow for a longer review period and
+    # should be advertised widely.
+    #
+    (lib.filter (v:
+
+      # gnu-config infers the vendor "pc" for these Nix doubles, but
+      # nixpkgs has used ${cpu}-unknown-linux-gnu for a very long time.
+      v != "x86_64-linux" && v != "i686-linux" &&
+      v != "x86_64-linux-gnu" && v != "i686-linux-gnu" &&
+      v != "x86_64-darwin" && v != "aarch64-darwin" &&
+
+      # We have been shipping Broadcom VC4 forks of gcc/binutils
+      # using nonstandard triples since 4aa1ffae041bb9c65eb3067e9dbaaa70710ed100
+      (canonicalize v) != "vc4-elf"
+
+      # This triple is special to GHC/Cabal/GHCJS and not recognized by autotools
+      # See: https://gitlab.haskell.org/ghc/ghc/-/commit/6636b670233522f01d002c9b97827d00289dbf5c
+      # https://github.com/ghcjs/ghcjs/issues/53
+      && (canonicalize v) != "javascript-unknown-ghcjs"
+    ))
+  ];
+in {
+  # This derivation invokes `gnu-config` on `$NIX_BUILD_CORES`-many
+  # cores to generate the expected test results.  The entire result
+  # set is saved as a single outpath, and is only rebuilt when the
+  # set of valid {cpus, vendors, kernels, abis} changes, which
+  # happens very infrequently.
+  #
+  expected-output-from-gnu-config =
+    pkgs.runCommandLocal "testTripleFromString" { } (
+
+      # We create a `Makefile` with a target for each test as a
+      # cheap way of using multiple cores
+      ''
+        echo '%:; ${pkgs.gnu-config}/config.sub $* &> results/$* || true' > Makefile
+      ''
+
+      # Now we run `make` on a gigantic list of targets (one for
+      # each triple we want to test)
+      + ''
+        mkdir results
+        make -j$NIX_BUILD_CORES --no-builtin-rules --keep-going ${lib.concatStringsSep " " filtered-triples}
+      ''
+
+      # And then dump all the results as a single JSON file.  This
+      # ensures that even for jillions of test cases, only a single
+      # derivation and outpath will be left on OfBorg and Hydra.
+      + ''
+        cd results
+        (echo '{'
+         for triple in *; do
+           echo '"'$triple'":'
+           echo -n '"'
+           cat $triple
+           echo '",'
+         done
+         echo '"":""}') | tr -d "\n" > $out
+      '');
+
+  # colordiff -u <(nix eval --json -f lib/tests/triples.nix results-from-nixpkgs | jq)
+  results-from-nixpkgs =
+    lib.pipe filtered-triples [
+      (map
+        (triple: lib.nameValuePair
+          triple
+          (canonicalize triple)))
+      lib.listToAttrs
+    ];
+
+  # Construct a test case for each element of `filtered-triples`.
+  # The `expected-output` is taken as a parameter rather than from
+  # the sibling attribute above in order to avoid IFD (see
+  # `lib/tests/release.nix`).
+  tests = expected-output:
+    let expected-parsed = builtins.fromJSON (builtins.readFile expected-output);
+    in lib.runTests
+      (lib.pipe filtered-triples [
+        (map
+          (triple:
+            let
+              testName = "testTripleFromString_${triple}";
+            in lib.nameValuePair testName {
+              expected = expected-parsed.${triple};
+              expr = canonicalize triple;
+            })
+        )
+        builtins.listToAttrs
+      ]);
+}
+
