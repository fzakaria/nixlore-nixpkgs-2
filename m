From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] texlive: make scope
Date: Mon, 21 Aug 2023 21:39:13 +0000
Message-ID: <250626.patch.093a2fb66388@nixpkgs.nixlore.dev>
In-Reply-To: <250626@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626/commits/093a2fb66388b3e8107f84d5b287f7d603eeeea6
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix    |  14 +-
 .../tools/typesetting/tex/texlive/combine.nix |  10 +-
 .../tools/typesetting/tex/texlive/default.nix | 130 ++++++++++--------
 .../tex/texlive/tlpdb-overrides.nix           |   8 +-
 4 files changed, 89 insertions(+), 73 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index dd1822de4925e..2929aef248937 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, fetchpatch, buildPackages
-, texlive
+, bin, combine, pkgs
 , zlib, libiconv, libpng, libX11
 , freetype, gd, libXaw, icu, ghostscript, libXpm, libXmu, libXext
 , perl, perlPackages, python3Packages, pkg-config
@@ -93,8 +93,8 @@ core = stdenv.mkDerivation rec {
   ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     # configure: error: tangle was not found but is required when cross-compiling.
     # dev (himktables) is used when building hitex to generate the additional source file hitables.c
-    texlive.bin.core
-    texlive.bin.core.dev
+    bin.core
+    bin.core.dev
   ];
 
   buildInputs = [
@@ -196,7 +196,7 @@ core = stdenv.mkDerivation rec {
 };
 
 
-inherit (core-big) metafont mflua metapost luatex luahbtex luajittex xetex;
+inherit (bin.core-big) metafont mflua metapost luatex luahbtex luajittex xetex;
 core-big = stdenv.mkDerivation { #TODO: upmendex
   pname = "texlive-core-big.bin";
   inherit version;
@@ -394,7 +394,7 @@ pygmentex = python3Packages.buildPythonApplication rec {
   inherit (src) version;
   format = "other";
 
-  src = assertFixedHash pname (lib.head (builtins.filter (p: p.tlType == "run") texlive.pygmentex.pkgs));
+  src = assertFixedHash pname (lib.head (builtins.filter (p: p.tlType == "run") pkgs.pygmentex.pkgs));
 
   propagatedBuildInputs = with python3Packages; [ pygments chardet ];
 
@@ -475,7 +475,7 @@ xdvi = stdenv.mkDerivation {
 
 xpdfopen = stdenv.mkDerivation {
   pname = "texlive-xpdfopen.bin";
-  inherit (lib.head texlive.xpdfopen.pkgs) version;
+  inherit (lib.head pkgs.xpdfopen.pkgs) version;
 
   inherit (common) src;
 
@@ -510,7 +510,7 @@ xindy = stdenv.mkDerivation {
 
   nativeBuildInputs = [
     pkg-config perl
-    (texlive.combine { inherit (texlive) scheme-basic cyrillic ec; })
+    (combine { inherit (pkgs) scheme-basic cyrillic ec; })
   ];
   buildInputs = [ clisp libiconv perl ];
 
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 8a32657271683..09aaba4e275c6 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -1,6 +1,6 @@
 { lib, buildEnv, runCommand, writeText, makeWrapper, libfaketime, makeFontsConf
 , perl, bash, coreutils, gnused, gnugrep, gawk, ghostscript
-, bin, tl }:
+, bin, pkgs }:
 # combine =
 args@{
   pkgFilter ? (pkg: pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "core"
@@ -49,7 +49,7 @@ let
     paths = lib.catAttrs "outPath" pkgList.nonbin;
 
     # mktexlsr
-    nativeBuildInputs = [ (lib.last tl."texlive.infra".pkgs) ];
+    nativeBuildInputs = [ (lib.last pkgs."texlive.infra".pkgs) ];
 
     postBuild = # generate ls-R database
     ''
@@ -107,9 +107,9 @@ in (buildEnv {
   nativeBuildInputs = [
     makeWrapper
     libfaketime
-    (lib.last tl."texlive.infra".pkgs) # mktexlsr
-    (lib.last tl.texlive-scripts.pkgs) # fmtutil, updmap
-    (lib.last tl.texlive-scripts-extra.pkgs) # texlinks
+    (lib.last pkgs."texlive.infra".pkgs) # mktexlsr
+    (lib.last pkgs.texlive-scripts.pkgs) # fmtutil, updmap
+    (lib.last pkgs.texlive-scripts-extra.pkgs) # texlinks
     perl
   ];
 
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 96bc6f61e4f0e..d776a21b4750a 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -2,47 +2,16 @@
   - source: ../../../../../doc/languages-frameworks/texlive.xml
   - current html: https://nixos.org/nixpkgs/manual/#sec-language-texlive
 */
-{ stdenv, lib, fetchurl, runCommand, writeText, buildEnv
-, callPackage, ghostscript_headless, harfbuzz
-, makeWrapper, installShellFiles
-, python3, ruby, perl, tk, jdk, bash, snobol4
-, coreutils, findutils, gawk, getopt, gnugrep, gnumake, gnupg, gnused, gzip, ncurses, zip
-, libfaketime, asymptote, biber-ms, makeFontsConf
-, useFixedHashes ? true
+{ lib
+, makeScopeWithSplicing', pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget, pkgsHostHost, pkgsHostTarget
 , recurseIntoAttrs
+, fetchurl, runCommand
+, ghostscript_headless, harfbuzz
+, useFixedHashes ? true
 }:
 let
-  # various binaries (compiled)
-  bin = callPackage ./bin.nix {
-    ghostscript = ghostscript_headless;
-    harfbuzz = harfbuzz.override {
-      withIcu = true; withGraphite2 = true;
-    };
-    inherit useFixedHashes;
-  };
-
-  # function for creating a working environment from a set of TL packages
-  combine = import ./combine.nix {
-    inherit bin buildEnv lib makeWrapper writeText runCommand
-      perl libfaketime makeFontsConf bash tl coreutils gawk gnugrep gnused;
-    ghostscript = ghostscript_headless;
-  };
-
   tlpdb = import ./tlpdb.nix;
 
-  tlpdbVersion = tlpdb."00texlive.config";
-
-  # the set of TeX Live packages, collections, and schemes; using upstream naming
-  overriddenTlpdb = let
-    overrides = import ./tlpdb-overrides.nix {
-      inherit
-        lib bin tlpdb tlpdbxz tl
-        installShellFiles
-        coreutils findutils gawk getopt ghostscript_headless gnugrep
-        gnumake gnupg gnused gzip ncurses perl python3 ruby zip;
-    };
-  in overrides tlpdb;
-
   version = {
     # day of the snapshot being taken
     year = "2023";
@@ -88,24 +57,26 @@ let
   # map: name -> fixed-output hash
   fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixed-hashes.nix);
 
-  buildTeXLivePackage = import ./build-texlive-package.nix {
-    inherit lib fetchurl runCommand bash jdk perl python3 ruby snobol4 tk;
-    texliveBinaries = bin;
-  };
-
-  tl = lib.mapAttrs (pname: { revision, extraRevision ? "", ... }@args:
-    buildTeXLivePackage (args
-      # NOTE: the fixed naming scheme must match generate-fixed-hashes.nix
-      // { inherit mirrors pname; fixedHashes = fixedHashes."${pname}-${toString revision}${extraRevision}" or { }; }
-      // lib.optionalAttrs (args ? deps) { deps = map (n: tl.${n}) (args.deps or [ ]); })
-  ) overriddenTlpdb;
+  tlpdbVersion = tlpdb."00texlive.config";
 
   assertions = with lib;
     assertMsg (tlpdbVersion.year == version.texliveYear) "TeX Live year in texlive does not match tlpdb.nix, refusing to evaluate" &&
     assertMsg (tlpdbVersion.frozen == version.final) "TeX Live final status in texlive does not match tlpdb.nix, refusing to evaluate";
 
-in
-  tl // {
+  # the function defining the recursive attribute set that eventually makes up the texlive scope
+  addPackages = self:
+    let
+      callPackage = self.newScope {
+        ghostscript = ghostscript_headless;
+        harfbuzz = harfbuzz.override { withIcu = true; withGraphite2 = true; };
+        inherit useFixedHashes;
+        # make the tlpdb used by callPackage the "source" tlpdb above, not the one in the scope
+        # TODO: rename one of them to make things less confusing
+        inherit tlpdb;
+      };
+    in  {
+
+    inherit callPackage;
 
     tlpdb = {
       # nested in an attribute set to prevent them from appearing in search
@@ -113,12 +84,27 @@ in
       xz = tlpdbxz;
     };
 
-    bin = assert assertions; bin // {
-      # for backward compatibility
-      latexindent = lib.findFirst (p: p.tlType == "bin") tl.latexindent.pkgs;
-    };
+    bin = assert assertions; callPackage ./bin.nix { };
+
+    combine = assert assertions; callPackage ./combine.nix { };
+
+    pkgs = let
+      buildTeXLivePackage = callPackage ./build-texlive-package.nix { texliveBinaries = self.bin; };
+
+      overrides = callPackage ./tlpdb-overrides.nix { tlpdbxz = self.tlpdb.xz; };
+
+      overriddenTlpdb = overrides tlpdb;
+
+      makePackageSet = tlpdb:
+        lib.mapAttrs (pname: { revision, extraRevision ? "", ... }@args:
+          buildTeXLivePackage (args
+            # NOTE: the fixed naming scheme must match generate-fixed-hashes.nix
+            // { inherit mirrors pname; fixedHashes = fixedHashes."${pname}-${toString revision}${extraRevision}" or { }; }
+            // lib.optionalAttrs (args ? deps) { deps = map (n: self.pkgs.${n}) (args.deps or [ ]); })
+        ) tlpdb;
+
+    in lib.makeOverridable makePackageSet overriddenTlpdb;
 
-    combine = assert assertions; combine;
 
     # Pre-defined combined packages for TeX Live schemes,
     # to make nix-env usage more comfortable and build selected on Hydra.
@@ -155,15 +141,45 @@ in
             maintainers = with lib.maintainers;  [ veprbl ];
             license = licenses.${pname};
           }
-          (combine {
+          (self.combine {
             ${pname} = attrs;
             extraName = "combined" + lib.removePrefix "scheme" pname;
             extraVersion = with version; if final then "-final" else ".${year}${month}${day}";
           })
         )
-        { inherit (tl)
+        { inherit (self.pkgs)
             scheme-basic scheme-context scheme-full scheme-gust scheme-infraonly
             scheme-medium scheme-minimal scheme-small scheme-tetex;
         }
     );
-  }
+  };
+
+  texlive = makeScopeWithSplicing' {
+    # We select the things we want in the splices explicitly to avoid infinite
+    # recursion that occurs when using then compat fixups that reinsert pkgs
+    # into the toplevel
+    # TODO: switch to generateSplicesForMkScope when the compat layer is removed
+    otherSplices = {
+      selfBuildBuild   = { inherit (pkgsBuildBuild.texlive)  bin pkgs combine combined; };
+      selfBuildHost    = { inherit (pkgsBuildHost.texlive)   bin pkgs combine combined; };
+      selfBuildTarget  = { inherit (pkgsBuildTarget.texlive) bin pkgs combine combined; };
+      selfHostHost     = { inherit (pkgsHostHost.texlive)    bin pkgs combine combined; };
+      selfHostTarget   = { inherit (pkgsHostTarget.texlive)  bin pkgs combine combined; };
+      selfTargetTarget = { };
+    };
+    f = addPackages;
+  };
+
+  applyOverScope = f: scope: f (scope // {
+      overrideScope = g: applyOverScope f (scope.overrideScope g);
+  });
+
+  # for backward compability
+  compatFixups = scope:
+    scope.pkgs // scope // {
+      bin = scope.bin // {
+        latexindent = lib.findFirst (p: p.tlType == "bin") scope.pkgs.latexindent.pkgs;
+      };
+    };
+
+in applyOverScope compatFixups texlive
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
index 4d2ce46ed4757..f687b7bd1d4cb 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
@@ -1,4 +1,4 @@
-{ lib, tlpdb, bin, tlpdbxz, tl
+{ lib, tlpdb, bin, tlpdbxz, pkgs
 , installShellFiles
 , coreutils, findutils, gawk, getopt, ghostscript_headless, gnugrep
 , gnumake, gnupg, gnused, gzip, ncurses, perl, python3, ruby, zip
@@ -134,7 +134,7 @@ in lib.recursiveUpdate orig rec {
 
   texlive-scripts.binlinks = {
     mktexfmt = "fmtutil";
-    texhash = (lib.last tl."texlive.infra".pkgs) + "/bin/mktexlsr";
+    texhash = (lib.last pkgs."texlive.infra".pkgs) + "/bin/mktexlsr";
   };
 
   texlive-scripts-extra.binlinks = {
@@ -391,14 +391,14 @@ in lib.recursiveUpdate orig rec {
     license = [ "gpl2Plus" ] ++ lib.toList bin.core.meta.license.shortName ++ orig."texlive.infra".license or [ ];
 
     scriptsFolder = "texlive";
-    extraBuildInputs = [ coreutils gnused gnupg (lib.last tl.kpathsea.pkgs) (perl.withPackages (ps: with ps; [ Tk ])) ];
+    extraBuildInputs = [ coreutils gnused gnupg (lib.last pkgs.kpathsea.pkgs) (perl.withPackages (ps: with ps; [ Tk ])) ];
 
     # make tlmgr believe it can use kpsewhich to evaluate TEXMFROOT
     postFixup = ''
       substituteInPlace "$out"/bin/tlmgr \
         --replace 'if (-r "$bindir/$kpsewhichname")' 'if (1)'
       sed -i '2i$ENV{PATH}='"'"'${lib.makeBinPath [ gnupg ]}'"'"' . ($ENV{PATH} ? ":$ENV{PATH}" : '"'''"');' "$out"/bin/tlmgr
-      sed -i '2iPATH="${lib.makeBinPath [ coreutils gnused (lib.last tl.kpathsea.pkgs) ]}''${PATH:+:$PATH}"' "$out"/bin/mktexlsr
+      sed -i '2iPATH="${lib.makeBinPath [ coreutils gnused (lib.last pkgs.kpathsea.pkgs) ]}''${PATH:+:$PATH}"' "$out"/bin/mktexlsr
     '';
 
     # add minimal texlive.tlpdb
