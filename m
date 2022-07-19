From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/top-level/release.nix: disallow symbol clash between 'pkgs' and local jobs
Date: Tue, 19 Jul 2022 06:59:40 +0000
Message-ID: <182058.patch.3c017440b41e@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058/commits/3c017440b41eefcd413b5bf828311df77155d62a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change exposes symbol override that accidentally caused job loss on hydra:

    $ nix repl ./release.nix
    error: jobs: Unexpected attribute collision between 'jobs' and 'pkgs': stdenvBootstrapTools

Added assert makes sure attribute clashes would not be re-introduced.
---
 pkgs/top-level/release.nix | 335 +++++++++++++++++++------------------
 1 file changed, 174 insertions(+), 161 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index bac3d1b1171d..2381224c7872 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -31,169 +31,182 @@ let
   ] (arch: builtins.elem "${arch}-darwin" systemsWithAnySupport);
 
   jobs =
-    { tarball = import ./make-tarball.nix { inherit pkgs nixpkgs officialRelease supportedSystems; };
-
-      metrics = import ./metrics.nix { inherit pkgs nixpkgs; };
-
-      manual = import ../../doc { inherit pkgs nixpkgs; };
-      lib-tests = import ../../lib/tests/release.nix { inherit pkgs; };
-      pkgs-lib-tests = import ../pkgs-lib/tests { inherit pkgs; };
-
-      darwin-tested = if supportDarwin.x86_64 then pkgs.releaseTools.aggregate
-        { name = "nixpkgs-darwin-${jobs.tarball.version}";
-          meta.description = "Release-critical builds for the Nixpkgs darwin channel";
-          constituents =
-            [ jobs.tarball
-              jobs.cabal2nix.x86_64-darwin
-              jobs.ghc.x86_64-darwin
-              jobs.git.x86_64-darwin
-              jobs.go.x86_64-darwin
-              jobs.mariadb.x86_64-darwin
-              jobs.nix.x86_64-darwin
-              jobs.nixpkgs-review.x86_64-darwin
-              jobs.nix-info.x86_64-darwin
-              jobs.nix-info-tested.x86_64-darwin
-              jobs.openssh.x86_64-darwin
-              jobs.openssl.x86_64-darwin
-              jobs.pandoc.x86_64-darwin
-              jobs.postgresql.x86_64-darwin
-              jobs.python3.x86_64-darwin
-              jobs.ruby.x86_64-darwin
-              jobs.rustc.x86_64-darwin
-              # blocking ofBorg CI 2020-02-28
-              # jobs.stack.x86_64-darwin
-              jobs.stdenv.x86_64-darwin
-              jobs.vim.x86_64-darwin
-              jobs.cachix.x86_64-darwin
-
-              # UI apps
-              # jobs.firefox-unwrapped.x86_64-darwin
-              jobs.qt5.qtmultimedia.x86_64-darwin
-              jobs.inkscape.x86_64-darwin
-              jobs.gimp.x86_64-darwin
-              jobs.emacs.x86_64-darwin
-              jobs.wireshark.x86_64-darwin
-              jobs.transmission-gtk.x86_64-darwin
-
-              # Tests
-              /*
-              jobs.tests.cc-wrapper.x86_64-darwin
-              jobs.tests.cc-wrapper-clang.x86_64-darwin
-              jobs.tests.cc-wrapper-libcxx.x86_64-darwin
-              jobs.tests.stdenv-inputs.x86_64-darwin
-              jobs.tests.macOSSierraShared.x86_64-darwin
-              jobs.tests.patch-shebangs.x86_64-darwin
-              */
-            ];
-        } else null;
-
-      unstable = pkgs.releaseTools.aggregate
-        { name = "nixpkgs-${jobs.tarball.version}";
-          meta.description = "Release-critical builds for the Nixpkgs unstable channel";
-          constituents =
-            [ jobs.tarball
-              jobs.metrics
-              jobs.manual
-              jobs.lib-tests
-              jobs.pkgs-lib-tests
-              jobs.stdenv.x86_64-linux
-              jobs.cargo.x86_64-linux
-              jobs.go.x86_64-linux
-              jobs.linux.x86_64-linux
-              jobs.pandoc.x86_64-linux
-              jobs.python3.x86_64-linux
-              # Needed by contributors to test PRs (by inclusion of the PR template)
-              jobs.nixpkgs-review.x86_64-linux
-              # Needed for support
-              jobs.nix-info.x86_64-linux
-              jobs.nix-info-tested.x86_64-linux
-              # Ensure that X11/GTK are in order.
-              jobs.firefox-unwrapped.x86_64-linux
-              jobs.cachix.x86_64-linux
-
-              /*
-              jobs.tests.cc-wrapper.x86_64-linux
-              jobs.tests.cc-wrapper-gcc7.x86_64-linux
-              jobs.tests.cc-wrapper-gcc8.x86_64-linux
-
-              # broken see issue #40038
-
-              jobs.tests.cc-wrapper-clang.x86_64-linux
-              jobs.tests.cc-wrapper-libcxx.x86_64-linux
-              jobs.tests.cc-wrapper-clang-5.x86_64-linux
-              jobs.tests.cc-wrapper-libcxx-5.x86_64-linux
-              jobs.tests.cc-wrapper-clang-6.x86_64-linux
-              jobs.tests.cc-wrapper-libcxx-6.x86_64-linux
-              jobs.tests.cc-multilib-gcc.x86_64-linux
-              jobs.tests.cc-multilib-clang.x86_64-linux
-              jobs.tests.stdenv-inputs.x86_64-linux
-              jobs.tests.patch-shebangs.x86_64-linux
-              */
-            ]
-            ++ lib.collect lib.isDerivation jobs.stdenvBootstrapTools
-            ++ lib.optionals supportDarwin.x86_64 [
-              jobs.stdenv.x86_64-darwin
-              jobs.cargo.x86_64-darwin
-              jobs.cachix.x86_64-darwin
-              jobs.go.x86_64-darwin
-              jobs.python3.x86_64-darwin
-              jobs.nixpkgs-review.x86_64-darwin
-              jobs.nix-info.x86_64-darwin
-              jobs.nix-info-tested.x86_64-darwin
-              jobs.git.x86_64-darwin
-              jobs.mariadb.x86_64-darwin
-              jobs.vim.x86_64-darwin
-              jobs.inkscape.x86_64-darwin
-              jobs.qt5.qtmultimedia.x86_64-darwin
-              /*
-              jobs.tests.cc-wrapper.x86_64-darwin
-              jobs.tests.cc-wrapper-gcc7.x86_64-darwin
-              # jobs.tests.cc-wrapper-gcc8.x86_64-darwin
-              jobs.tests.cc-wrapper-clang.x86_64-darwin
-              jobs.tests.cc-wrapper-libcxx.x86_64-darwin
-              jobs.tests.cc-wrapper-clang-5.x86_64-darwin
-              jobs.tests.cc-wrapper-libcxx-6.x86_64-darwin
-              jobs.tests.cc-wrapper-clang-6.x86_64-darwin
-              jobs.tests.cc-wrapper-libcxx-6.x86_64-darwin
-              jobs.tests.stdenv-inputs.x86_64-darwin
-              jobs.tests.macOSSierraShared.x86_64-darwin
-              jobs.tests.patch-shebangs.x86_64-darwin
-              */
-            ];
-        };
-
-      stdenvBootstrapTools = with lib;
-        genAttrs systemsWithAnySupport
-          (system: {
-            inherit
-              (import ../stdenv/linux/make-bootstrap-tools.nix {
-                localSystem = { inherit system; };
-              })
-              dist test;
-          })
-        # darwin is special in this
-        // optionalAttrs supportDarwin.x86_64 {
-          x86_64-darwin =
-            let
-              bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; };
-            in {
-              # Lightweight distribution and test
-              inherit (bootstrap) dist test;
-              # Test a full stdenv bootstrap from the bootstrap tools definition
-              inherit (bootstrap.test-pkgs) stdenv;
-            };
-        } // optionalAttrs supportDarwin.aarch64 {
-          # Cross compiled bootstrap tools
-          aarch64-darwin =
-            let
-              bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; crossSystem = "aarch64-darwin"; };
-            in {
-              # Distribution only for now
-              inherit (bootstrap) dist;
-            };
+    let nonPackageJobs =
+      { tarball = import ./make-tarball.nix { inherit pkgs nixpkgs officialRelease supportedSystems; };
+
+        metrics = import ./metrics.nix { inherit pkgs nixpkgs; };
+
+        manual = import ../../doc { inherit pkgs nixpkgs; };
+        lib-tests = import ../../lib/tests/release.nix { inherit pkgs; };
+        pkgs-lib-tests = import ../pkgs-lib/tests { inherit pkgs; };
+
+        darwin-tested = if supportDarwin.x86_64 then pkgs.releaseTools.aggregate
+          { name = "nixpkgs-darwin-${jobs.tarball.version}";
+            meta.description = "Release-critical builds for the Nixpkgs darwin channel";
+            constituents =
+              [ jobs.tarball
+                jobs.cabal2nix.x86_64-darwin
+                jobs.ghc.x86_64-darwin
+                jobs.git.x86_64-darwin
+                jobs.go.x86_64-darwin
+                jobs.mariadb.x86_64-darwin
+                jobs.nix.x86_64-darwin
+                jobs.nixpkgs-review.x86_64-darwin
+                jobs.nix-info.x86_64-darwin
+                jobs.nix-info-tested.x86_64-darwin
+                jobs.openssh.x86_64-darwin
+                jobs.openssl.x86_64-darwin
+                jobs.pandoc.x86_64-darwin
+                jobs.postgresql.x86_64-darwin
+                jobs.python3.x86_64-darwin
+                jobs.ruby.x86_64-darwin
+                jobs.rustc.x86_64-darwin
+                # blocking ofBorg CI 2020-02-28
+                # jobs.stack.x86_64-darwin
+                jobs.stdenv.x86_64-darwin
+                jobs.vim.x86_64-darwin
+                jobs.cachix.x86_64-darwin
+
+                # UI apps
+                # jobs.firefox-unwrapped.x86_64-darwin
+                jobs.qt5.qtmultimedia.x86_64-darwin
+                jobs.inkscape.x86_64-darwin
+                jobs.gimp.x86_64-darwin
+                jobs.emacs.x86_64-darwin
+                jobs.wireshark.x86_64-darwin
+                jobs.transmission-gtk.x86_64-darwin
+
+                # Tests
+                /*
+                jobs.tests.cc-wrapper.x86_64-darwin
+                jobs.tests.cc-wrapper-clang.x86_64-darwin
+                jobs.tests.cc-wrapper-libcxx.x86_64-darwin
+                jobs.tests.stdenv-inputs.x86_64-darwin
+                jobs.tests.macOSSierraShared.x86_64-darwin
+                jobs.tests.patch-shebangs.x86_64-darwin
+                */
+              ];
+          } else null;
+
+        unstable = pkgs.releaseTools.aggregate
+          { name = "nixpkgs-${jobs.tarball.version}";
+            meta.description = "Release-critical builds for the Nixpkgs unstable channel";
+            constituents =
+              [ jobs.tarball
+                jobs.metrics
+                jobs.manual
+                jobs.lib-tests
+                jobs.pkgs-lib-tests
+                jobs.stdenv.x86_64-linux
+                jobs.cargo.x86_64-linux
+                jobs.go.x86_64-linux
+                jobs.linux.x86_64-linux
+                jobs.pandoc.x86_64-linux
+                jobs.python3.x86_64-linux
+                # Needed by contributors to test PRs (by inclusion of the PR template)
+                jobs.nixpkgs-review.x86_64-linux
+                # Needed for support
+                jobs.nix-info.x86_64-linux
+                jobs.nix-info-tested.x86_64-linux
+                # Ensure that X11/GTK are in order.
+                jobs.firefox-unwrapped.x86_64-linux
+                jobs.cachix.x86_64-linux
+
+                /*
+                jobs.tests.cc-wrapper.x86_64-linux
+                jobs.tests.cc-wrapper-gcc7.x86_64-linux
+                jobs.tests.cc-wrapper-gcc8.x86_64-linux
+
+                # broken see issue #40038
+
+                jobs.tests.cc-wrapper-clang.x86_64-linux
+                jobs.tests.cc-wrapper-libcxx.x86_64-linux
+                jobs.tests.cc-wrapper-clang-5.x86_64-linux
+                jobs.tests.cc-wrapper-libcxx-5.x86_64-linux
+                jobs.tests.cc-wrapper-clang-6.x86_64-linux
+                jobs.tests.cc-wrapper-libcxx-6.x86_64-linux
+                jobs.tests.cc-multilib-gcc.x86_64-linux
+                jobs.tests.cc-multilib-clang.x86_64-linux
+                jobs.tests.stdenv-inputs.x86_64-linux
+                jobs.tests.patch-shebangs.x86_64-linux
+                */
+              ]
+              ++ lib.collect lib.isDerivation jobs.stdenvBootstrapTools
+              ++ lib.optionals supportDarwin.x86_64 [
+                jobs.stdenv.x86_64-darwin
+                jobs.cargo.x86_64-darwin
+                jobs.cachix.x86_64-darwin
+                jobs.go.x86_64-darwin
+                jobs.python3.x86_64-darwin
+                jobs.nixpkgs-review.x86_64-darwin
+                jobs.nix-info.x86_64-darwin
+                jobs.nix-info-tested.x86_64-darwin
+                jobs.git.x86_64-darwin
+                jobs.mariadb.x86_64-darwin
+                jobs.vim.x86_64-darwin
+                jobs.inkscape.x86_64-darwin
+                jobs.qt5.qtmultimedia.x86_64-darwin
+                /*
+                jobs.tests.cc-wrapper.x86_64-darwin
+                jobs.tests.cc-wrapper-gcc7.x86_64-darwin
+                # jobs.tests.cc-wrapper-gcc8.x86_64-darwin
+                jobs.tests.cc-wrapper-clang.x86_64-darwin
+                jobs.tests.cc-wrapper-libcxx.x86_64-darwin
+                jobs.tests.cc-wrapper-clang-5.x86_64-darwin
+                jobs.tests.cc-wrapper-libcxx-6.x86_64-darwin
+                jobs.tests.cc-wrapper-clang-6.x86_64-darwin
+                jobs.tests.cc-wrapper-libcxx-6.x86_64-darwin
+                jobs.tests.stdenv-inputs.x86_64-darwin
+                jobs.tests.macOSSierraShared.x86_64-darwin
+                jobs.tests.patch-shebangs.x86_64-darwin
+                */
+              ];
           };
 
-    } // (mapTestOn ((packagePlatforms pkgs) // {
+        stdenvBootstrapTools = with lib;
+          genAttrs systemsWithAnySupport
+            (system: {
+              inherit
+                (import ../stdenv/linux/make-bootstrap-tools.nix {
+                  localSystem = { inherit system; };
+                })
+                dist test;
+            })
+          # darwin is special in this
+          // optionalAttrs supportDarwin.x86_64 {
+            x86_64-darwin =
+              let
+                bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; };
+              in {
+                # Lightweight distribution and test
+                inherit (bootstrap) dist test;
+                # Test a full stdenv bootstrap from the bootstrap tools definition
+                inherit (bootstrap.test-pkgs) stdenv;
+              };
+          } // optionalAttrs supportDarwin.aarch64 {
+            # Cross compiled bootstrap tools
+            aarch64-darwin =
+              let
+                bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; crossSystem = "aarch64-darwin"; };
+              in {
+                # Distribution only for now
+                inherit (bootstrap) dist;
+              };
+            };
+
+       };
+    # Do not allow attribute collision between jobs inserted in
+    # 'nonPackageAttrs' and jobs pulled in from 'pkgs'.
+    # Conflicts usually cause silent job drops like in
+    #   https://github.com/NixOS/nixpkgs/pull/182058
+    nonPackageAttrs = lib.attrNames nonPackageJobs;
+    packageAttrs = lib.attrNames pkgs;
+    attributeCollisions = lib.intersectLists nonPackageAttrs packageAttrs;
+    in assert lib.assertMsg
+              (attributeCollisions == [])
+              "jobs: Unexpected attribute collision between 'jobs' and 'pkgs': ${lib.concatStringsSep " " attributeCollisions}";
+
+    nonPackageJobs // (mapTestOn ((packagePlatforms pkgs) // {
       haskell.compiler = packagePlatforms pkgs.haskell.compiler;
       haskellPackages = packagePlatforms pkgs.haskellPackages;
       idrisPackages = packagePlatforms pkgs.idrisPackages;
