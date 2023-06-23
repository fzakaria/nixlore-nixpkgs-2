From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] release.nix: Format with nixpkgs-fmt
Date: Fri, 23 Jun 2023 15:32:58 +0000
Message-ID: <239400.patch.bbb570dc3294@nixpkgs.nixlore.dev>
In-Reply-To: <239400@nixpkgs.nixlore.dev>
References: <239400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239400/commits/bbb570dc3294f3204d89e92562fedcfe6f2af0d2
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 217 ++++++++++++++++++++-----------------
 1 file changed, 115 insertions(+), 102 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 6d1070dfa5ef..e371f50bda31 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -1,12 +1,12 @@
 /* This file defines the builds that constitute the Nixpkgs.
-   Everything defined here ends up in the Nixpkgs channel.  Individual
-   jobs can be tested by running:
+  Everything defined here ends up in the Nixpkgs channel.  Individual
+  jobs can be tested by running:
 
-   $ nix-build pkgs/top-level/release.nix -A <jobname>.<system>
+  $ nix-build pkgs/top-level/release.nix -A <jobname>.<system>
 
-   e.g.
+  e.g.
 
-   $ nix-build pkgs/top-level/release.nix -A coreutils.x86_64-linux
+  $ nix-build pkgs/top-level/release.nix -A coreutils.x86_64-linux
 */
 { nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; revision = "0000000000000000000000000000000000000000"; }
 , officialRelease ? false
@@ -16,19 +16,21 @@
   # Strip most of attributes when evaluating to spare memory usage
 , scrubJobs ? true
   # Attributes passed to nixpkgs. Don't build packages marked as unfree.
-, nixpkgsArgs ? { config = {
-    allowUnfree = false;
-    inHydra = true;
-    permittedInsecurePackages = [
-      # *Exceptionally*, those packages will be cached with their *secure* dependents
-      # because they will reach EOL in the middle of the 23.05 release
-      # and it will be too much painful for our users to recompile them
-      # for no real reason.
-      # Remove them for 23.11.
-      "nodejs-16.20.0"
-      "openssl-1.1.1u"
-    ];
-  }; }
+, nixpkgsArgs ? {
+    config = {
+      allowUnfree = false;
+      inHydra = true;
+      permittedInsecurePackages = [
+        # *Exceptionally*, those packages will be cached with their *secure* dependents
+        # because they will reach EOL in the middle of the 23.05 release
+        # and it will be too much painful for our users to recompile them
+        # for no real reason.
+        # Remove them for 23.11.
+        "nodejs-16.20.0"
+        "openssl-1.1.1u"
+      ];
+    };
+  }
 }:
 
 with import ./release-lib.nix { inherit supportedSystems scrubJobs nixpkgsArgs; };
@@ -40,10 +42,12 @@ let
   supportDarwin = lib.genAttrs [
     "x86_64"
     "aarch64"
-  ] (arch: builtins.elem "${arch}-darwin" systemsWithAnySupport);
+  ]
+    (arch: builtins.elem "${arch}-darwin" systemsWithAnySupport);
 
   nonPackageJobs =
-    { tarball = import ./make-tarball.nix { inherit pkgs nixpkgs officialRelease supportedSystems; };
+    {
+      tarball = import ./make-tarball.nix { inherit pkgs nixpkgs officialRelease supportedSystems; };
 
       metrics = import ./metrics.nix { inherit pkgs nixpkgs; };
 
@@ -51,59 +55,65 @@ let
       lib-tests = import ../../lib/tests/release.nix { inherit pkgs; };
       pkgs-lib-tests = import ../pkgs-lib/tests { inherit pkgs; };
 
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
-              jobs.tests.stdenv.hooks.patch-shebangs.x86_64-darwin
-              */
-            ];
-        } else null;
+      darwin-tested =
+        if supportDarwin.x86_64 then
+          pkgs.releaseTools.aggregate
+            {
+              name = "nixpkgs-darwin-${jobs.tarball.version}";
+              meta.description = "Release-critical builds for the Nixpkgs darwin channel";
+              constituents =
+                [
+                  jobs.tarball
+                  jobs.cabal2nix.x86_64-darwin
+                  jobs.ghc.x86_64-darwin
+                  jobs.git.x86_64-darwin
+                  jobs.go.x86_64-darwin
+                  jobs.mariadb.x86_64-darwin
+                  jobs.nix.x86_64-darwin
+                  jobs.nixpkgs-review.x86_64-darwin
+                  jobs.nix-info.x86_64-darwin
+                  jobs.nix-info-tested.x86_64-darwin
+                  jobs.openssh.x86_64-darwin
+                  jobs.openssl.x86_64-darwin
+                  jobs.pandoc.x86_64-darwin
+                  jobs.postgresql.x86_64-darwin
+                  jobs.python3.x86_64-darwin
+                  jobs.ruby.x86_64-darwin
+                  jobs.rustc.x86_64-darwin
+                  # blocking ofBorg CI 2020-02-28
+                  # jobs.stack.x86_64-darwin
+                  jobs.stdenv.x86_64-darwin
+                  jobs.vim.x86_64-darwin
+                  jobs.cachix.x86_64-darwin
+
+                  # UI apps
+                  # jobs.firefox-unwrapped.x86_64-darwin
+                  jobs.qt5.qtmultimedia.x86_64-darwin
+                  jobs.inkscape.x86_64-darwin
+                  jobs.gimp.x86_64-darwin
+                  jobs.emacs.x86_64-darwin
+                  jobs.wireshark.x86_64-darwin
+                  jobs.transmission-gtk.x86_64-darwin
+
+                  # Tests
+                  /*
+                    jobs.tests.cc-wrapper.x86_64-darwin
+                    jobs.tests.cc-wrapper-clang.x86_64-darwin
+                    jobs.tests.cc-wrapper-libcxx.x86_64-darwin
+                    jobs.tests.stdenv-inputs.x86_64-darwin
+                    jobs.tests.macOSSierraShared.x86_64-darwin
+                    jobs.tests.stdenv.hooks.patch-shebangs.x86_64-darwin
+                  */
+                ];
+            } else null;
 
       unstable = pkgs.releaseTools.aggregate
-        { name = "nixpkgs-${jobs.tarball.version}";
+        {
+          name = "nixpkgs-${jobs.tarball.version}";
           meta.description = "Release-critical builds for the Nixpkgs unstable channel";
           constituents =
-            [ jobs.tarball
+            [
+              jobs.tarball
               jobs.metrics
               jobs.manual
               jobs.lib-tests
@@ -124,22 +134,22 @@ let
               jobs.cachix.x86_64-linux
 
               /*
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
-              jobs.tests.stdenv.hooks.patch-shebangs.x86_64-linux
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
+                jobs.tests.stdenv.hooks.patch-shebangs.x86_64-linux
               */
             ]
             ++ lib.collect lib.isDerivation jobs.stdenvBootstrapTools
@@ -158,18 +168,18 @@ let
               jobs.inkscape.x86_64-darwin
               jobs.qt5.qtmultimedia.x86_64-darwin
               /*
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
-              jobs.tests.stdenv.hooks.patch-shebangs.x86_64-darwin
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
+                jobs.tests.stdenv.hooks.patch-shebangs.x86_64-darwin
               */
             ];
         };
@@ -183,7 +193,8 @@ let
                   localSystem = { inherit system; };
                 };
               };
-            in {
+            in
+            {
               inherit (bootstrap) dist test;
             }
           else if hasSuffix "-darwin" system then
@@ -191,7 +202,8 @@ let
               bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix {
                 localSystem = { inherit system; };
               };
-            in {
+            in
+            {
               # Lightweight distribution and test
               inherit (bootstrap) dist test;
               # Test a full stdenv bootstrap from the bootstrap tools definition
@@ -229,8 +241,9 @@ let
       perlPackages = { };
 
       darwin = packagePlatforms pkgs.darwin // {
-        xcode = {};
+        xcode = { };
       };
-    } ));
+    }));
 
-in jobs
+in
+jobs
