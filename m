From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/90] Add `haskell.lib.incremental` utility
Date: Mon, 28 Nov 2022 19:50:09 +0000
Message-ID: <203499.patch.6db05c845fa0@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/6db05c845fa06d706da450ec39a7776e0307aa50
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new `incremental` utility for Haskell CI that
supports incremental builds based on the approach outlined
in this blog post:

https://harry.garrood.me/blog/easy-incremental-haskell-ci-builds-with-ghc-9.4/

The basic idea is that instead of Nix doing a full build
for a package, we split every build into two builds:

- A full build at an older point in time

  e.g. a daily or weekly time boundary

- An incremental build relative to the last full build

  This incremental build reuses the build products left
  over from the most recent full build.

In order to do this, though, we need a way to "snap" a
package's `git` source input to an earlier point in time
(e.g. a daily boundary or weekly boundary).  This would
allow multiple incremental builds to share the same
full rebuild if they snap to the same time boundary.

The approach I went with to make that possible was to
extend Nix's `builtins.fetchGit` to support a new `date`
argument and you can find the corresponding PR for that
here:

https://github.com/NixOS/nix/pull/7362

That is why the `incremental` utility added here requires
a sufficiently new version of Nix (one that would incorporate
that change, presuming it is merged).

This also requires GHC 9.4 or newer in order to pick up a fix
to GHC's change detection logic, as described in  more detail
in the above blog post.

However, if you satisfy those requirements then this works
exactly the way you'd expect: all of the incremental builds
only have to build the diff since the last time boundary.
Moreover, if CI caches the full build then developers can
also run `nix build` locally and only have to build the diff, too.
---
 .../haskell-modules/generic-builder.nix       | 31 ++++++++---
 .../haskell-modules/lib/compose.nix           | 55 +++++++++++++++++++
 .../haskell-modules/lib/default.nix           |  2 +
 3 files changed, 81 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index bf1f2c387ad9..ccd16c752620 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -79,6 +79,7 @@ in
 , enableSeparateBinOutput ? false
 , enableSeparateDataOutput ? false
 , enableSeparateDocOutput ? doHaddock
+, enableSeparateDistOutput ? false
 , # Don't fail at configure time if there are multiple versions of the
   # same package in the (recursive) dependencies of the package being
   # built. Will delay failures, if any, to compile time.
@@ -88,6 +89,10 @@ in
   # This can make it slightly faster to load this library into GHCi, but takes
   # extra disk space and compile time.
   enableLibraryForGhci ? false
+  # Set this to a previous build of this same package to reuse the build
+  # products from that prior build as a starting point for accelerating this
+  # build
+, previousBuild ? null
 } @ args:
 
 assert editedCabalFile != null -> revision != null;
@@ -304,7 +309,8 @@ stdenv.mkDerivation ({
   outputs = [ "out" ]
          ++ (optional enableSeparateDataOutput "data")
          ++ (optional enableSeparateDocOutput "doc")
-         ++ (optional enableSeparateBinOutput "bin");
+         ++ (optional enableSeparateBinOutput "bin")
+         ++ (optional enableSeparateDistOutput "dist");
   setOutputFlags = false;
 
   pos = builtins.unsafeGetAttrPos "pname" args;
@@ -457,11 +463,16 @@ stdenv.mkDerivation ({
     runHook postConfigure
   '';
 
-  buildPhase = ''
-    runHook preBuild
-    ${setupCommand} build ${buildTarget}${crossCabalFlagsString}${buildFlagsString}
-    runHook postBuild
-  '';
+  buildPhase =
+    optionalString (previousBuild != null) ''
+      mkdir -p dist/build
+      tar --extract --gzip --directory dist/build --file ${previousBuild.dist}
+    ''
+    + ''
+      runHook preBuild
+      ${setupCommand} build ${buildTarget}${crossCabalFlagsString}${buildFlagsString}
+      runHook postBuild
+    '';
 
   inherit doCheck;
 
@@ -540,7 +551,9 @@ stdenv.mkDerivation ({
     mkdir -p $doc
     ''}
     ${optionalString enableSeparateDataOutput "mkdir -p $data"}
-
+    ${optionalString enableSeparateDistOutput ''
+    tar --create --gzip --mtime='1970-01-01T00:00:00Z' --file "$dist" --directory dist/build .
+    ''}
     runHook postInstall
   '';
 
@@ -705,6 +718,10 @@ stdenv.mkDerivation ({
 // optionalAttrs (args ? preFixup)               { inherit preFixup; }
 // optionalAttrs (args ? postFixup)              { inherit postFixup; }
 // optionalAttrs (args ? dontStrip)              { inherit dontStrip; }
+// optionalAttrs enableSeparateDistOutput {
+     # Don't strip the dist output
+     preFixupHooks = [ "outputs=(\${outputs[@]/dist})" ];
+   }
 // optionalAttrs (stdenv.buildPlatform.libc == "glibc"){ LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive"; }
 )
 )
diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 5f7e127c0b4d..232a44e8f958 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -463,4 +463,59 @@ rec {
   allowInconsistentDependencies = overrideCabal (drv: {
     allowInconsistentDependencies = true;
   });
+
+  # The motivation for this utility is for use for CI builds in order to avoid a
+  # full rebuild on every commit to the trunk development branch or every pull
+  # request.  For more details, see:
+  #
+  # https://harry.garrood.me/blog/easy-incremental-haskell-ci-builds-with-ghc-9.4/
+  #
+  # This accelerates a Haskell package build by building the package
+  # "incrementally", meaning that a "full" rebuild is only done once every
+  # interval and all rebuilds in between are "incremental", meaning that each
+  # incremental build reuses the `dist` directory from the last full rebuild.
+  #
+  # This only works for packages that use `git` for their source.
+  incremental = { interval }: pkg:
+    let
+      requiredNixVersion = "2.12.0";
+      requiredGHCVersion = "9.4";
+    in
+      if builtins.compareVersions requiredNixVersion builtins.nixVersion == 1 then
+        abort "pkgs.haskell.lib.incremental requires Nix version ${requiredNixVersion} or newer"
+      else if builtins.compareVersions requiredGHCVersion pkg.passthru.compiler.version == 1 then
+        abort "pkgs.haskell.lib.incremental requires GHC version ${requiredGHCVersion} or newer"
+      else
+        overrideCabal
+          (old: {
+            previousBuild =
+              overrideCabal
+              (old: {
+                enableSeparateDistOutput = true;
+                src =
+                  let
+                    srcAttributes =
+                      if lib.isAttrs old.src
+                      then old.src
+                      else { url = old.src; };
+
+                    url = srcAttributes.url or null;
+                    name = srcAttributes.name or null;
+                    submodules = srcAttributes.fetchSubmodules or null;
+
+                  in
+                    builtins.fetchGit
+                      { ${ if name == null then null else "name" } = name;
+                        ${ if url == null then null else "url" } = url;
+                        ${ if submodules == null then null else "submodules" } = submodules;
+                        date =
+                          let
+                            now = builtins.currentTime;
+                          in
+                            "${toString ((now / interval) * interval)}";
+                      };
+              })
+              pkg;
+          })
+          pkg;
 }
diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
index 581e9aa1016f..b59127d633c4 100644
--- a/pkgs/development/haskell-modules/lib/default.nix
+++ b/pkgs/development/haskell-modules/lib/default.nix
@@ -354,4 +354,6 @@ rec {
   # same package in the (recursive) dependencies of the package being
   # built. Will delay failures, if any, to compile time.
   allowInconsistentDependencies = compose.allowInconsistentDependencies;
+
+  incremental = pkgs: args: compose.incremental args pkgs;
 }
