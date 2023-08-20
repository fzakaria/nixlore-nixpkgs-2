From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] texlive: create scope with splices
Date: Sun, 20 Aug 2023 20:21:57 +0000
Message-ID: <250416.patch.80933cc7acd1@nixpkgs.nixlore.dev>
In-Reply-To: <250416@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416/commits/80933cc7acd1d5b2ea875fa899da0190c48cc2f7
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial step to convert the texlive attribute into a scope with slices.
This commit does not add the self references needed to make
.overrideScope useful.
---
 pkgs/tools/typesetting/tex/texlive/bin.nix    |  6 +-
 .../tex/texlive/build-texlive-package.nix     | 10 +-
 .../tools/typesetting/tex/texlive/default.nix | 97 ++++++++++++-------
 3 files changed, 64 insertions(+), 49 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index dd1822de4925..0970214ad344 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -394,7 +394,7 @@ pygmentex = python3Packages.buildPythonApplication rec {
   inherit (src) version;
   format = "other";
 
-  src = assertFixedHash pname (lib.head (builtins.filter (p: p.tlType == "run") texlive.pygmentex.pkgs));
+  src = assertFixedHash pname texlive.__pkgs.pygmentex.tex;
 
   propagatedBuildInputs = with python3Packages; [ pygments chardet ];
 
@@ -475,7 +475,7 @@ xdvi = stdenv.mkDerivation {
 
 xpdfopen = stdenv.mkDerivation {
   pname = "texlive-xpdfopen.bin";
-  inherit (lib.head texlive.xpdfopen.pkgs) version;
+  inherit (texlive.__pkgs.xpdfopen) version;
 
   inherit (common) src;
 
@@ -510,7 +510,7 @@ xindy = stdenv.mkDerivation {
 
   nativeBuildInputs = [
     pkg-config perl
-    (texlive.combine { inherit (texlive) scheme-basic cyrillic ec; })
+    (texlive.__withPackages (ps: with ps; [ scheme-basic cyrillic ec ]))
   ];
   buildInputs = [ clisp libiconv perl ];
 
diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index 4580ec67320c..7d381906aec6 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -65,18 +65,10 @@ let
     lib.optional hasInfo info;
   outputs = lib.catAttrs "tlOutputName" all;
 
-  # texlive.combine compatibility layer
-  # TODO move to upper level
-  pkgs = [ tex ] ++
-    lib.optional hasDocfiles (texdoc // { inherit hasManpages; }) ++
-    lib.optional hasSource texsource ++
-    lib.optional hasTlpkg tlpkg ++
-    lib.optional hasBinfiles out;
-
   # emulate multi-output derivation plus additional metadata
   # (out is handled in mkContainer)
   passthru = {
-    inherit all outputs pname pkgs;
+    inherit all outputs pname;
     revision = toString revision + extraRevision;
     version = version + extraVersion;
     outputSpecified = true;
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 1dbf43b5282f..d8b09b9cd7f1 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -5,12 +5,16 @@
 { stdenv, lib, fetchurl, runCommand, writeText, buildEnv
 , callPackage, ghostscript_headless, harfbuzz
 , makeWrapper
+, generateSplicesForMkScope, makeScopeWithSplicing', texliveAttr ? "texlive"
 , python3, ruby, perl, tk, jdk, bash, snobol4
 , coreutils, findutils, gawk, getopt, gnugrep, gnumake, gnupg, gnused, gzip, ncurses, zip
 , libfaketime, asymptote, biber-ms, makeFontsConf
 , useFixedHashes ? true
 , recurseIntoAttrs
 }:
+
+# function whose fixed point is the texlive scope
+let makeTeXLive = self:
 let
   # various binaries (compiled)
   bin = callPackage ./bin.nix {
@@ -21,14 +25,6 @@ let
     inherit useFixedHashes;
   };
 
-  # texlive.combine backward compatibility: wrapped __buildEnv to provide old interface
-  # function for creating a working environment from a set of TL packages
-  combine = import ./combine-wrapper.nix {
-    inherit bin __buildEnv combinePkgs buildEnv lib makeWrapper writeText runCommand
-      stdenv perl libfaketime makeFontsConf bash tl coreutils gawk gnugrep gnused;
-    ghostscript = ghostscript_headless;
-  };
-
   tlpdb = import ./tlpdb.nix;
 
   tlpdbVersion = tlpdb."00texlive.config";
@@ -160,7 +156,7 @@ let
 
       texlive-scripts.binlinks = {
         mktexfmt = "fmtutil";
-        texhash = (lib.last tl."texlive.infra".pkgs) + "/bin/mktexlsr";
+        texhash = tl."texlive.infra" + "/bin/mktexlsr";
       };
 
       texlive-scripts-extra.binlinks = {
@@ -403,14 +399,14 @@ let
         license = [ "gpl2Plus" ] ++ lib.toList bin.core.meta.license.shortName ++ orig."texlive.infra".license or [ ];
 
         scriptsFolder = "texlive";
-        extraBuildInputs = [ coreutils gnused gnupg (lib.last tl.kpathsea.pkgs) (perl.withPackages (ps: with ps; [ Tk ])) ];
+        extraBuildInputs = [ coreutils gnused gnupg tl.kpathsea (perl.withPackages (ps: with ps; [ Tk ])) ];
 
         # make tlmgr believe it can use kpsewhich to evaluate TEXMFROOT
         postFixup = ''
           substituteInPlace "$out"/bin/tlmgr \
             --replace 'if (-r "$bindir/$kpsewhichname")' 'if (1)'
           sed -i '2i$ENV{PATH}='"'"'${lib.makeBinPath [ gnupg ]}'"'"' . ($ENV{PATH} ? ":$ENV{PATH}" : '"'''"');' "$out"/bin/tlmgr
-          sed -i '2iPATH="${lib.makeBinPath [ coreutils gnused (lib.last tl.kpathsea.pkgs) ]}''${PATH:+:$PATH}"' "$out"/bin/mktexlsr
+          sed -i '2iPATH="${lib.makeBinPath [ coreutils gnused tl.kpathsea ]}''${PATH:+:$PATH}"' "$out"/bin/mktexlsr
         '';
 
         # add minimal texlive.tlpdb
@@ -479,22 +475,7 @@ let
       // lib.optionalAttrs (args ? deps) { deps = map (n: tl.${n}) (args.deps or [ ]); })
   ) overriddenTlpdb;
 
-  # combine a set of TL packages into a single TL meta-package
-  combinePkgs = pkgList: lib.catAttrs "pkg" (
-    let
-      # a TeX package is an attribute set { pkgs = [ ... ]; ... } where pkgs is a list of derivations
-      # the derivations make up the TeX package and optionally (for backward compatibility) its dependencies
-      tlPkgToSets = { pkgs, ... }: map ({ tlType, version ? "", outputName ? "", ... }@pkg: {
-          # outputName required to distinguish among bin.core-big outputs
-          key = "${pkg.pname or pkg.name}.${tlType}-${version}-${outputName}";
-          inherit pkg;
-        }) pkgs;
-      pkgListToSets = lib.concatMap tlPkgToSets; in
-    builtins.genericClosure {
-      startSet = pkgListToSets pkgList;
-      operator = { pkg, ... }: pkgListToSets (pkg.tlDeps or []);
-    });
-
+  # TODO the assertions are oblivious to overrides
   assertions = with lib;
     assertMsg (tlpdbVersion.year == version.texliveYear) "TeX Live year in texlive does not match tlpdb.nix, refusing to evaluate" &&
     assertMsg (tlpdbVersion.frozen == version.final) "TeX Live final status in texlive does not match tlpdb.nix, refusing to evaluate" &&
@@ -503,13 +484,6 @@ let
          fods = filter (p: isDerivation p && p.tlType != "bin") all;
       in builtins.all (p: assertMsg (p ? outputHash) "The TeX Live package '${p.pname + lib.optionalString (p.tlType != "run") ("." + p.tlType)}' does not have a fixed output hash. Please read UPGRADING.md on how to build a new 'fixed-hashes.nix'.") fods));
 
-  # texlive.combine compatibility layer:
-  # export packages as `texlive.pname = { pkgs = [ ... ]; };`
-  combineCompatLayer = attrs:
-    lib.mapAttrs (n: p: {
-      pkgs = p.pkgs;
-    }) attrs.__pkgs // attrs;
-
   __buildEnv = import ./buildenv.nix {
     self = { inherit bin; __pkgs = tl; };
     ghostscript = ghostscript_headless;
@@ -518,7 +492,7 @@ let
   };
 
 in
-  combineCompatLayer {
+  {
     # unstable interface, subject to change!
     inherit __buildEnv;
     __pkgs = tl;
@@ -532,7 +506,7 @@ in
 
     bin = assert assertions; bin // {
       # for backward compatibility
-      latexindent = lib.findFirst (p: p.tlType == "bin") tl.latexindent.pkgs;
+      latexindent = tl.latexindent;
     };
 
     combine = assert assertions; combine;
@@ -581,4 +555,53 @@ in
         )
     );
 
-  }
+  };
+
+  ### texlive.combine compatibility layer:
+  # convert multi-output packages to lists of packages
+  toListOfPkgs = p: p.pkgs or
+    (lib.optional (p ? tex) (p.tex // { tlType = "run"; })
+      ++ lib.optional (p ? texdoc) (p.texdoc // { tlType = "doc"; } // lib.optionalAttrs (p ? man) { hasManpages = true; })
+      ++ lib.optional (p ? texsource) (p.texsource // { tlType = "source"; })
+      ++ lib.optional (p ? tlpkg) (p.tlpkg // { tlType = "tlpkg"; })
+      ++ lib.optional (p ? out) (p.out // { tlType = "bin"; }));
+
+  # combine a set of TL packages into a single TL meta-package
+  combinePkgs = pkgList: lib.catAttrs "pkg" (
+    let
+      # a TeX package is an attribute set { pkgs = [ ... ]; ... } where pkgs is a list of derivations
+      # the derivations make up the TeX package and optionally (for backward compatibility) its dependencies
+      tlPkgToSets = p: map ({ tlType, version ? "", outputName ? "", ... }@pkg: {
+          # outputName required to distinguish among bin.core-big outputs
+          key = "${pkg.pname or pkg.name}.${tlType}-${version}-${outputName}";
+          inherit pkg;
+        }) (toListOfPkgs p);
+      pkgListToSets = lib.concatMap tlPkgToSets; in
+    builtins.genericClosure {
+      startSet = pkgListToSets pkgList;
+      operator = { pkg, ... }: pkgListToSets (pkg.tlDeps or []);
+    });
+
+  # wrapped __buildEnv that accepts old packages
+  combine = attrs: import ./combine-wrapper.nix {
+    inherit (attrs) __buildEnv;
+    inherit combinePkgs buildEnv lib makeWrapper writeText runCommand
+      stdenv perl libfaketime makeFontsConf bash coreutils gawk gnugrep gnused;
+    ghostscript = ghostscript_headless;
+  };
+
+  # export packages as `texlive.pname = { pkgs = [ ... ]; };`
+  combineCompatLayer = attrs:
+    lib.mapAttrs (n: p: { pkgs = toListOfPkgs p; }) attrs.__pkgs
+    // attrs
+    // {
+      combine = combine attrs;
+      # reapply the compatibility layer after overrides
+      overrideScope = g: combineCompatLayer (attrs.overrideScope g);
+    };
+
+in
+combineCompatLayer (makeScopeWithSplicing' {
+  f = makeTeXLive;
+  otherSplices = generateSplicesForMkScope texliveAttr;
+})
