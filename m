From: "Dusk Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] texlive: rename combine -> buildTexliveCombinedEnv
Date: Sun, 25 Apr 2021 05:11:31 +0000
Message-ID: <120578.patch.d822ae0320c5@nixpkgs.nixlore.dev>
In-Reply-To: <120578@nixpkgs.nixlore.dev>
References: <120578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120578/commits/d822ae0320c5f486022bfecaa9f2aac38555d19b
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alias is provided.
---
 doc/languages-frameworks/texlive.section.md    | 16 ++++++++--------
 .../libraries/physics/rivet/default.nix        |  2 +-
 .../python-modules/dot2tex/default.nix         |  4 ++--
 pkgs/games/dwarf-fortress/default.nix          |  4 ++--
 pkgs/misc/lilypond/default.nix                 |  4 ++--
 pkgs/test/texlive/default.nix                  |  8 ++++++--
 pkgs/tools/graphics/gnuplot/default.nix        |  2 +-
 pkgs/tools/typesetting/tex/dblatex/default.nix |  4 ++--
 pkgs/tools/typesetting/tex/mftrace/default.nix |  4 ++--
 pkgs/tools/typesetting/tex/nix/default.nix     |  4 ++--
 .../tools/typesetting/tex/texlive/UPGRADING.md | 14 +++++++-------
 pkgs/tools/typesetting/tex/texlive/bin.nix     |  4 ++--
 pkgs/tools/typesetting/tex/texlive/default.nix |  9 +++++----
 pkgs/top-level/all-packages.nix                | 18 +++++++++---------
 pkgs/top-level/python-packages.nix             |  2 +-
 15 files changed, 52 insertions(+), 47 deletions(-)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index c3028731f4e9..213a577d8d5e 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -8,17 +8,17 @@ Since release 15.09 there is a new TeX Live packaging that lives entirely under
 - It typically won't work to use separately installed packages together. Instead, you can build a custom set of packages like this:
 
   ```nix
-  texlive.combine {
-    inherit (texlive) scheme-small collection-langkorean algorithms cm-super;
+  texlive.buildTexliveCombinedEnv {
+    inherit (texlive.texlivePackages) scheme-small collection-langkorean algorithms cm-super;
   }
   ```
 
 - There are all the schemes, collections and a few thousand packages, as defined upstream (perhaps with tiny differences).
-- By default you only get executables and files needed during runtime, and a little documentation for the core packages. To change that, you need to add `pkgFilter` function to `combine`.
+- By default you only get executables and files needed during runtime, and a little documentation for the core packages. To change that, you need to add `pkgFilter` function to `buildTexliveCombinedEnv`.
 
   ```nix
-  texlive.combine {
-    # inherit (texlive) whatever-you-want;
+  texlive.buildTexliveCombinedEnv {
+    # inherit (texlive.texlivePackages) whatever-you-want;
     pkgFilter = pkg:
       pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "cm-super";
     # elem tlType [ "run" "bin" "doc" "source" ]
@@ -31,7 +31,7 @@ Since release 15.09 there is a new TeX Live packaging that lives entirely under
   ```ShellSession
   $ nix repl
   nix-repl> :l <nixpkgs>
-  nix-repl> texlive.collection-[TAB]
+  nix-repl> texlive.texlivePackages.collection-[TAB]
   ```
 
 - Note that the wrapper assumes that the result has a chance to be useful. For example, the core executables should be present, as well as some core data files. The supported way of ensuring this is by including some scheme, for example `scheme-basic`, into the combination.
@@ -103,8 +103,8 @@ let
   };
   foiltex = { pkgs = [ foiltex_run ]; };
 
-  latex_with_foiltex = texlive.combine {
-    inherit (texlive) scheme-small;
+  latex_with_foiltex = texlive.buildTexliveCombinedEnv {
+    inherit (texlive.texlivePackages) scheme-small;
     inherit foiltex;
   };
 in
diff --git a/pkgs/development/libraries/physics/rivet/default.nix b/pkgs/development/libraries/physics/rivet/default.nix
index 9d3124987048..8fd778a176b9 100644
--- a/pkgs/development/libraries/physics/rivet/default.nix
+++ b/pkgs/development/libraries/physics/rivet/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-N+3ICilozhAxWJ5DumtJKHfKeQG+o4+Lt1NqXIz4EA0=";
   };
 
-  latex = texlive.combine { inherit (texlive)
+  latex = texlive.buildTexliveCombinedEnv { inherit (texlive.texlivePackages)
     scheme-basic
     collection-pstricks
     collection-fontsrecommended
diff --git a/pkgs/development/python-modules/dot2tex/default.nix b/pkgs/development/python-modules/dot2tex/default.nix
index 2154f33bb8ba..f8852c21f110 100644
--- a/pkgs/development/python-modules/dot2tex/default.nix
+++ b/pkgs/development/python-modules/dot2tex/default.nix
@@ -28,8 +28,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ pyparsing ];
 
   checkInputs = [
-    (texlive.combine {
-      inherit (texlive) scheme-small preview pstricks;
+    (texlive.buildTexliveCombinedEnv {
+      inherit (texlive.texlivePackages) scheme-small preview pstricks;
     })
   ];
 
diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
index 2a4df9bf7cf7..5f92beb2433c 100644
--- a/pkgs/games/dwarf-fortress/default.nix
+++ b/pkgs/games/dwarf-fortress/default.nix
@@ -46,8 +46,8 @@ let
   versionToName = version: "dwarf-fortress_${lib.replaceStrings ["."] ["_"] version}";
 
   dwarf-therapist-original = pkgs.qt5.callPackage ./dwarf-therapist {
-    texlive = pkgs.texlive.combine {
-      inherit (pkgs.texlive) scheme-basic float caption wrapfig adjmulticol sidecap preprint enumitem;
+    texlive = pkgs.texlive.buildTexliveCombinedEnv {
+      inherit (pkgs.texlive.texlivePackages) scheme-basic float caption wrapfig adjmulticol sidecap preprint enumitem;
     };
   };
 
diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index d8db893f7d70..5d86f78411c5 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -2,8 +2,8 @@
 , python3, gettext, flex, perl, bison, pkg-config, autoreconfHook, dblatex
 , fontconfig, freetype, pango, fontforge, help2man, zip, netpbm, groff
 , makeWrapper, t1utils
-, texlive, tex ? texlive.combine {
-    inherit (texlive) scheme-small lh metafont epsf;
+, texlive, tex ? texlive.buildTexliveCombinedEnv {
+    inherit (texlive.texlivePackages) scheme-small lh metafont epsf;
   }
 }:
 
diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
index 7a6affd6cbe0..caebd633066a 100644
--- a/pkgs/test/texlive/default.nix
+++ b/pkgs/test/texlive/default.nix
@@ -1,9 +1,13 @@
 { runCommandNoCC, fetchurl, file, texlive, writeShellScript }:
 
+let
+  inherit (texlive) buildTexliveCombinedEnv;
+  tl = texlive.texlivePackages;
+in
 {
   chktex = runCommandNoCC "texlive-test-chktex" {
     nativeBuildInputs = [
-      (with texlive; combine { inherit scheme-infraonly chktex; })
+      (buildTexliveCombinedEnv { inherit (tl) scheme-infraonly chktex; })
     ];
     input = builtins.toFile "chktex-sample.tex" ''
       \documentclass{article}
@@ -40,7 +44,7 @@
 
   # test dvipng's limited capability to render postscript specials via GS
   dvipng.ghostscript = runCommandNoCC "texlive-test-ghostscript" {
-    nativeBuildInputs = [ file (with texlive; combine { inherit scheme-small dvipng; }) ];
+    nativeBuildInputs = [ file (buildTexliveCombinedEnv { inherit (tl) scheme-small dvipng; }) ];
     input = builtins.toFile "postscript-sample.tex" ''
       \documentclass{minimal}
       \begin{document}
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 2ad99c727d97..83a9aa8bc8e4 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -31,7 +31,7 @@ in
 
   buildInputs =
     [ cairo gd libcerf pango readline zlib ]
-    ++ lib.optional withTeXLive (texlive.combine { inherit (texlive) scheme-small; })
+    ++ lib.optional withTeXLive (texlive.combined.scheme-small)
     ++ lib.optional withLua lua
     ++ lib.optionals withX [ libX11 libXpm libXt libXaw ]
     ++ lib.optionals withQt [ qtbase qtsvg ]
diff --git a/pkgs/tools/typesetting/tex/dblatex/default.nix b/pkgs/tools/typesetting/tex/dblatex/default.nix
index dbd4fed1474d..0277410dcaac 100644
--- a/pkgs/tools/typesetting/tex/dblatex/default.nix
+++ b/pkgs/tools/typesetting/tex/dblatex/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchurl, python3, libxslt, texlive
 , enableAllFeatures ? false, imagemagick ? null, transfig ? null, inkscape ? null, fontconfig ? null, ghostscript ? null
 
-, tex ? texlive.combine { # satisfy all packages that ./configure mentions
-    inherit (texlive) scheme-basic epstopdf anysize appendix changebar
+, tex ? texlive.buildTexliveCombinedEnv { # satisfy all packages that ./configure mentions
+    inherit (texlive.texlivePackages) scheme-basic epstopdf anysize appendix changebar
       fancybox fancyvrb float footmisc listings jknapltx/*for mathrsfs.sty*/
       multirow overpic pdfpages pdflscape graphics stmaryrd subfigure titlesec wasysym
       # pkgs below don't seem requested by dblatex, but our manual fails without them
diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
index 627b08436581..086fc9dfc615 100644
--- a/pkgs/tools/typesetting/tex/mftrace/default.nix
+++ b/pkgs/tools/typesetting/tex/mftrace/default.nix
@@ -42,11 +42,11 @@ let self = stdenv.mkDerivation rec {
     wrapProgram $out/bin/mftrace --prefix PATH : ${lib.makeBinPath buildInputs}
   '';
 
-  # experimental texlive.combine support
+  # experimental texlive.buildTexliveCombinedEnv support
   # (note that only the bin/ folder will be combined into texlive)
   passthru.tlType = "bin";
   passthru.pkgs = [ self ] ++
-    (with texlive; kpathsea.pkgs ++ t1utils.pkgs ++ metafont.pkgs);
+    (let tl = texlive.texlivePackages; in tl.kpathsea.pkgs ++ tl.t1utils.pkgs ++ tl.metafont.pkgs);
 
   meta = with lib; {
     description = "Scalable PostScript Fonts for MetaFont";
diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
index 4ee45bf4bc8f..c08bea7bad1f 100644
--- a/pkgs/tools/typesetting/tex/nix/default.nix
+++ b/pkgs/tools/typesetting/tex/nix/default.nix
@@ -17,9 +17,9 @@ rec {
     assert generatePDF -> !generatePS;
 
     let
-      tex = pkgs.texlive.combine
+      tex = pkgs.texlive.buildTexliveCombinedEnv
         # always include basic stuff you need for LaTeX
-        ({inherit (pkgs.texlive) scheme-basic;} // texPackages);
+        ({inherit (pkgs.texlive.texlivePackages) scheme-basic;} // texPackages);
     in
 
     pkgs.stdenv.mkDerivation {
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index 71c42917394f..a36adaa3f425 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -1,8 +1,8 @@
 # Notes on maintaining/upgrading
 
-## Upgrading texlive.bin
+## Upgrading texlive.texliveBin
 
-texlive contains a few binaries, defined in bin.nix and released once a year.
+texlive contains a few binaries, defined in `bin.nix` and released once a year.
 
 In order to reduce closure size for users who just need a few of them, we split it into
 packages such as core, core-big, xvdi, etc. This requires making assumptions
@@ -12,13 +12,13 @@ you upgrade you may have to do some work here.
 
 ## Updating the package set
 
-texlive contains several thousand packages from CTAN, defined in pkgs.nix.
+texlive contains several thousand packages from CTAN, defined in `pkgs.nix`.
 
 The CTAN mirrors are not version-controlled and continuously moving,
 with more than 100 updates per month.
 
-To create a consistent and reproducible package set in nixpkgs, we snapshot CTAN
-and generate nix expressions for all packages in texlive at that point.
+To create a consistent and reproducible package set in Nixpkgs, we snapshot CTAN
+and generate Nix expressions for all packages in texlive at that point.
 
 We mirror CTAN sources of this snapshot on community-operated servers and on IPFS.
 
@@ -35,8 +35,8 @@ See https://tug.org/texlive/acquire-mirror.html for instructions.
 
 
 ```bash
-curl -L http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/tlpkg/texlive.tlpdb.xz \
-         | xzcat | uniq -u | sed -rn -f ./tl2nix.sed > ./pkgs.nix
+curl -L "https://mirror.ctan.org/systems/texlive/tlnet/tlpkg/texlive.tlpdb.xz" \
+        | xzcat | uniq -u | sed -rn -f ./tl2nix.sed > ./pkgs.nix
 ```
 
 This will download a current snapshot of the CTAN package database `texlive.tlpdb.xz`
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 58a98e7268de..c5e2f195b276 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -6,7 +6,7 @@
 , brotli, cairo, pixman, xorg, clisp, biber, woff2, xxHash
 , makeWrapper, shortenPerlShebang
 # texlive
-, combine, texlivePackages
+, buildTexliveCombinedEnv, texlivePackages
 }:
 
 # Useful resource covering build options:
@@ -446,7 +446,7 @@ xindy = stdenv.mkDerivation {
 
   nativeBuildInputs = [
     pkg-config perl
-    (combine { inherit (tl) scheme-basic cyrillic ec; })
+    (buildTexliveCombinedEnv { inherit (tl) scheme-basic cyrillic ec; })
   ];
   buildInputs = [ clisp libiconv ];
 
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 599c58437e8d..659b2f76fe2c 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -60,6 +60,7 @@ let
     super.texlivePackages //
     mapAliases super {
       bin = warnRenamed "bin" "texliveBin" super.texliveBin; # added 2020-04-24
+      combine = super.buildTexliveCombinedEnv; # added 2020-04-24
     } //
     super;
 in
@@ -154,7 +155,7 @@ in {
   # combine a set of TL packages into a single TL meta-package
   combineTexlivePackages = let
     inherit (lib) concatLists mapAttrsToList;
-  in pkgSet: concatLists # uniqueness is handled in `combine`
+  in pkgSet: concatLists # uniqueness is handled in `buildTexliveCombinedEnv`
     (mapAttrsToList (_n: a: a.pkgs) pkgSet);
 
   flattenTexlivePackage = let
@@ -183,7 +184,7 @@ in {
 
   # function for creating a working environment from a set of TL packages.
   # `ghostscript` could be without X, probably, but we use X for `texliveBin`.
-  combine = callPackage ./combine.nix { };
+  buildTexliveCombinedEnv = callPackage ./combine.nix { };
 
   # the set of TeX Live packages, collections, and schemes; using upstream naming
   originalTexlivePackages = tlPkgs self.texlivePackages;
@@ -223,14 +224,14 @@ in {
 
   buildTexliveSchemeEnv = let
     inherit (lib) addMetaAttrs removePrefix;
-    inherit (self) combine;
+    inherit (self) buildTexliveCombinedEnv;
     snapshot = self.texliveSnapshot;
   in pname: pkg:
     addMetaAttrs {
       description = "TeX Live environment for ${pname}";
       platforms = lib.platforms.all;
       maintainers = [ lib.maintainers.veprbl ];
-    } (combine {
+    } (buildTexliveCombinedEnv {
       ${pname} = pkg;
       extraName = "combined" + removePrefix "scheme" pname;
       extraVersion = ".${snapshot.year}${snapshot.month}${snapshot.day}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f48fd748e0d1..4eec45ca941b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1055,7 +1055,7 @@ in
   astc-encoder = callPackage ../tools/graphics/astc-encoder { };
 
   asymptote = callPackage ../tools/graphics/asymptote {
-    texLive = texlive.combine { inherit (texlive) scheme-small epsf cm-super texinfo; };
+    texLive = texlive.buildTexliveCombinedEnv { inherit (texlive.texlivePackages) scheme-small epsf cm-super texinfo; };
     gsl = gsl_1;
   };
 
@@ -3145,14 +3145,14 @@ in
 
   asciidoc-full = appendToName "full" (asciidoc.override {
     inherit (python3.pkgs) pygments;
-    texlive = texlive.combine { inherit (texlive) scheme-minimal dvipng; };
+    texlive = texlive.buildTexliveCombinedEnv { inherit (texlive.texlivePackages) scheme-minimal dvipng; };
     w3m = w3m-batch;
     enableStandardFeatures = true;
   });
 
   asciidoc-full-with-plugins = appendToName "full-with-plugins" (asciidoc.override {
     inherit (python3.pkgs) pygments;
-    texlive = texlive.combine { inherit (texlive) scheme-minimal dvipng; };
+    texlive = texlive.buildTexliveCombinedEnv { inherit (texlive.texlivePackages) scheme-minimal dvipng; };
     w3m = w3m-batch;
     enableStandardFeatures = true;
     enableExtraPlugins = true;
@@ -11128,13 +11128,13 @@ in
   mint = callPackage ../development/compilers/mint { };
 
   mitscheme = callPackage ../development/compilers/mit-scheme {
-   texLive = texlive.combine { inherit (texlive) scheme-small; };
+   texLive = texlive.combined.scheme-small;
    texinfo = texinfo5;
    xlibsWrapper = null;
   };
 
   mitschemeX11 = mitscheme.override {
-   texLive = texlive.combine { inherit (texlive) scheme-small; };
+   texLive = texlive.combined.scheme-small;
    texinfo = texinfo5;
    enableX11 = true;
   };
@@ -18308,8 +18308,8 @@ in
 
   R = callPackage ../applications/science/math/R {
     # TODO: split docs into a separate output
-    texLive = texlive.combine {
-      inherit (texlive) scheme-small inconsolata helvetic texinfo fancyvrb cm-super;
+    texLive = texlive.buildTexliveCombinedEnv {
+      inherit (texlive.texlivePackages) scheme-small inconsolata helvetic texinfo fancyvrb cm-super;
     };
     withRecommendedPackages = false;
     inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
@@ -23957,7 +23957,7 @@ in
 
   ipe = libsForQt514.callPackage ../applications/graphics/ipe {
     ghostscript = ghostscriptX;
-    texlive = texlive.combine { inherit (texlive) scheme-small; };
+    texlive = texlive.combined.scheme-small;
     lua5 = lua5_3;
   };
 
@@ -29390,7 +29390,7 @@ in
   ecm = callPackage ../applications/science/math/ecm { };
 
   eukleides = callPackage ../applications/science/math/eukleides {
-    texLive = texlive.combine { inherit (texlive) scheme-small; };
+    texLive = texlive.combined.scheme-small;
     texinfo = texinfo4;
   };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc78e1b143de..01626a5b197b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8155,7 +8155,7 @@ in {
   sphinxcontrib-spelling = callPackage ../development/python-modules/sphinxcontrib-spelling { };
 
   sphinxcontrib-tikz = callPackage ../development/python-modules/sphinxcontrib-tikz {
-    texLive = pkgs.texlive.combine { inherit (pkgs.texlive) scheme-small standalone pgfplots; };
+    texLive = pkgs.texlive.buildTexliveCombinedEnv { inherit (pkgs.texlive.texlivePackages) scheme-small standalone pgfplots; };
   };
 
   sphinxcontrib-websupport = if isPy3k then
