From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] texlive: fix cross
Date: Wed, 07 Jun 2023 01:36:54 +0000
Message-ID: <236382.patch.8aaefd97f9d8@nixpkgs.nixlore.dev>
In-Reply-To: <236382@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382/commits/8aaefd97f9d80e71fde7443c1796dbb683d3f4e0
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix | 27 +++----
 pkgs/tools/typesetting/tex/texlive/stable.nix | 71 ++++++++++++-------
 2 files changed, 57 insertions(+), 41 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index e6c8c4bd7467..1306f2104040 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -3,7 +3,7 @@
   - current html: https://nixos.org/nixpkgs/manual/#sec-language-texlive
 */
 { lib
-, makeScopeWithSplicing', generateSplicesForMkScope
+, makeScopeWithSplicing', pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget, pkgsHostHost, pkgsHostTarget
 , recurseIntoAttrs
 , fetchurl, runCommand
 , ghostscript_headless, harfbuzz, biber, asymptote
@@ -119,22 +119,15 @@ let
   };
 
   texlive = makeScopeWithSplicing' {
-    otherSplices = generateSplicesForMkScope "texlive";
+    otherSplices = {
+      selfBuildBuild = pkgsBuildBuild.callPackage ./. args;
+      selfBuildHost = pkgsBuildHost.callPackage ./. args;
+      selfBuildTarget = pkgsBuildTarget.callPackage ./. args;
+      selfHostHost = pkgsHostHost.callPackage ./. args;
+      selfHostTarget = pkgsHostTarget.callPackage ./. args;
+      selfTargetTarget = {};
+    };
     f = addPackages;
   };
 
-  applyOverScope = f: scope: f (scope // {
-      overrideScope = g: applyOverScope f (scope.overrideScope g);
-  });
-
-  # for backward compability
-  compatFixups = scope:
-    # TODO
-    scope.pkgs // # remove this line to fix cross
-    scope // {
-      bin = scope.bin // {
-        latexindent = lib.findFirst (p: p.tlType == "bin") scope.pkgs.latexindent.pkgs;
-      };
-    };
-
-in applyOverScope compatFixups texlive
+in texlive
diff --git a/pkgs/tools/typesetting/tex/texlive/stable.nix b/pkgs/tools/typesetting/tex/texlive/stable.nix
index 1da841870d3d..96c0221372ce 100644
--- a/pkgs/tools/typesetting/tex/texlive/stable.nix
+++ b/pkgs/tools/typesetting/tex/texlive/stable.nix
@@ -1,30 +1,53 @@
 { callPackage, lib, fetchurl, useFixedHashes ? true, fetchpatch }:
-lib.makeOverridable callPackage ./. rec {
-  version = {
-    texliveYear = 2022;
-    final = true;
-  };
+let
+  args = rec {
+    version = {
+      texliveYear = 2022;
+      final = true;
+    };
 
-  mirrors = with version; [
-    # tlnet-final snapshot; used when texlive.tlpdb is frozen
-    # the TeX Live yearly freeze typically happens in mid-March
-    "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString texliveYear}/tlnet-final"
-    "ftp://tug.org/texlive/historic/${toString texliveYear}/tlnet-final"
-    # mostly just kept to prevent rebuilds :)
-    "https://texlive.info/tlnet-archive/2023/03/19/tlnet"
-  ];
-
-  src = with version; fetchurl {
-    urls = [
-      "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString texliveYear}/texlive-${toString texliveYear}0321-source.tar.xz"
-      "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${toString texliveYear}/texlive-${toString texliveYear}0321-source.tar.xz"
+    mirrors = with version; [
+      # tlnet-final snapshot; used when texlive.tlpdb is frozen
+      # the TeX Live yearly freeze typically happens in mid-March
+      "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString texliveYear}/tlnet-final"
+      "ftp://tug.org/texlive/historic/${toString texliveYear}/tlnet-final"
+      # mostly just kept to prevent rebuilds :)
+      "https://texlive.info/tlnet-archive/2023/03/19/tlnet"
     ];
-    hash = "sha256-X/o0heUessRJBJZFD8abnXvXy55TNX2S20vNT9YXm1Y=";
+
+    src = with version; fetchurl {
+      urls = [
+        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString texliveYear}/texlive-${toString texliveYear}0321-source.tar.xz"
+        "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${toString texliveYear}/texlive-${toString texliveYear}0321-source.tar.xz"
+      ];
+      hash = "sha256-X/o0heUessRJBJZFD8abnXvXy55TNX2S20vNT9YXm1Y=";
+    };
+
+    tlpdb = import ./tlpdb.nix;
+    tlpdbxzHash = "sha256-vm7DmkH/h183pN+qt1p1wZ6peT2TcMk/ae0nCXsCoMw=";
+
+    fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixed-hashes.nix);
+    inherit useFixedHashes;
   };
 
-  tlpdb = import ./tlpdb.nix;
-  tlpdbxzHash = "sha256-vm7DmkH/h183pN+qt1p1wZ6peT2TcMk/ae0nCXsCoMw=";
+  applyOverScope = f: scope: f (scope // {
+      overrideScope = g: applyOverScope f (scope.overrideScope g);
+  });
+
+  # for backward compability
+  compatFixups = scope:
+    # TODO
+    scope.pkgs // # remove this line to fix cross
+    scope // {
+      bin = scope.bin // {
+        latexindent = lib.findFirst (p: p.tlType == "bin") scope.pkgs.latexindent.pkgs;
+      };
+    };
+
+  f = x: applyOverScope compatFixups (callPackage ./. x);
+
+# This construction ensures that the compat fixups are also applied when .override is used
+in applyOverScope compatFixups (lib.makeOverridable f args)
 
-  fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixed-hashes.nix);
-  inherit useFixedHashes;
-}
+# TODO: When using constructions like texlive.overrideScope ( ... ).override { ... },
+# the overrideScope has no effect.
