From: "Dusk Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] texlive: rename bin -> texliveBin
Date: Sun, 25 Apr 2021 05:11:27 +0000
Message-ID: <120578.patch.33612d3ac948@nixpkgs.nixlore.dev>
In-Reply-To: <120578@nixpkgs.nixlore.dev>
References: <120578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120578/commits/33612d3ac9482d52b72fdff2d9495873d2e79920
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alias that warns is provided.
---
 pkgs/applications/misc/gummi/default.nix      |  2 +-
 .../misc/zathura/core/default.nix             |  2 +-
 pkgs/desktops/gnome-3/core/evince/default.nix |  2 +-
 pkgs/desktops/mate/atril/default.nix          |  2 +-
 .../tools/typesetting/tex/texlive/combine.nix | 18 +++++-----
 .../tools/typesetting/tex/texlive/default.nix | 34 ++++++++++++++++---
 pkgs/top-level/aliases.nix                    |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 8 files changed, 44 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/gummi/default.nix b/pkgs/applications/misc/gummi/default.nix
index f0416e232dcd..1c3744a39e4b 100644
--- a/pkgs/applications/misc/gummi/default.nix
+++ b/pkgs/applications/misc/gummi/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     glib gtksourceview3 gtk3 gtkspell3 poppler
-    texlive.bin.core # needed for synctex
+    texlive.texliveBin.core # needed for synctex
   ];
 
   postInstall = ''
diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 5690dc0db104..29e580e44f84 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gtk girara libintl sqlite glib file librsvg
-    texlive.bin.core
+    texlive.texliveBin.core
   ] ++ optional stdenv.isLinux libseccomp
     ++ optional stdenv.isDarwin gtk-mac-integration;
 
diff --git a/pkgs/desktops/gnome-3/core/evince/default.nix b/pkgs/desktops/gnome-3/core/evince/default.nix
index 31828bad0af1..07510b3f434c 100644
--- a/pkgs/desktops/gnome-3/core/evince/default.nix
+++ b/pkgs/desktops/gnome-3/core/evince/default.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     pango
     poppler
     t1lib
-    texlive.bin.core # kpathsea for DVI support
+    texlive.texliveBin.core # kpathsea for DVI support
   ] ++ lib.optional supportXPS libgxps
     ++ lib.optionals supportMultimedia (with gst_all_1; [
       gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav ]);
diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
index 7e8afde588c6..c22c52c8bfcf 100644
--- a/pkgs/desktops/mate/atril/default.nix
+++ b/pkgs/desktops/mate/atril/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     mate.caja
     mate.mate-desktop
     hicolor-icon-theme
-    texlive.bin.core  # for synctex, used by the pdf back-end
+    texlive.texliveBin.core  # for synctex, used by the pdf back-end
   ]
   ++ optionals enableDjvu [ djvulibre ]
   ++ optionals enableEpub [ webkitgtk ]
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 8a3de82366bd..3b13c6d1fd84 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, buildEnv, makeWrapper, writeText
 , python3, ruby, perl, ghostscript
 , combineTexlivePackages
-, bin
+, texliveBin
 }:
 
 { pkgFilter ? (pkg: pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "core")
@@ -13,8 +13,8 @@ let
   pkgSet = removeAttrs args [ "pkgFilter" "extraName" "extraVersion" ] // {
     # include a fake "core" package
     core.pkgs = [
-      (bin.core.out // { pname = "core"; tlType = "bin"; })
-      (bin.core.doc // { pname = "core"; tlType = "doc"; })
+      (texliveBin.core.out // { pname = "core"; tlType = "bin"; })
+      (texliveBin.core.doc // { pname = "core"; tlType = "doc"; })
     ];
   };
   pkgList = rec {
@@ -42,7 +42,7 @@ let
     (map (p: p.outPath) (builtins.filter lib.isDerivation pkgs));
 
 in (buildEnv {
-  name = "texlive-${extraName}-${bin.texliveYear}${extraVersion}";
+  name = "texlive-${extraName}-${texliveBin.texliveYear}${extraVersion}";
 
   extraPrefix = "/share/texmf";
 
@@ -80,7 +80,7 @@ in (buildEnv {
     export TEXMFDIST="$out/share/texmf"
     export TEXMFSYSCONFIG="$out/share/texmf-config"
     export TEXMFSYSVAR="$out/share/texmf-var"
-    export PERL5LIB="$out/share/texmf/scripts/texlive:${bin.core.out}/share/texmf-dist/scripts/texlive"
+    export PERL5LIB="$out/share/texmf/scripts/texlive:${texliveBin.core.out}/share/texmf-dist/scripts/texlive"
   '' +
     # patch texmf-dist  -> $out/share/texmf
     # patch texmf-local -> $out/share/texmf-local
@@ -202,9 +202,9 @@ in (buildEnv {
     ln -sf fmtutil "$out/bin/mktexfmt"
 
     perl `type -P mktexlsr.pl` ./share/texmf
-    ${bin.texlinks} "$out/bin" && wrapBin
+    ${texliveBin.texlinks} "$out/bin" && wrapBin
     (perl `type -P fmtutil.pl` --sys --all || true) | grep '^fmtutil' # too verbose
-    #${bin.texlinks} "$out/bin" && wrapBin # do we need to regenerate format links?
+    #${texliveBin.texlinks} "$out/bin" && wrapBin # do we need to regenerate format links?
 
     # Disable unavailable map files
     echo y | perl `type -P updmap.pl` --sys --syncwithtrees --force
@@ -217,7 +217,7 @@ in (buildEnv {
   ''
     (
       cd "$out/share/texmf/scripts"
-      source '${bin.core.out}/share/texmf-dist/scripts/texlive/scripts.lst'
+      source '${texliveBin.core.out}/share/texmf-dist/scripts/texlive/scripts.lst'
       for s in $texmf_scripts; do
         [[ -x "./$s" ]] || continue
         tName="$(basename $s | sed 's/\.[a-z]\+$//')" # remove extension
@@ -277,7 +277,7 @@ in (buildEnv {
       )
     fi
   ''
-    + bin.cleanBrokenLinks
+    + texliveBin.cleanBrokenLinks
   ;
 }).overrideAttrs (_: { allowSubstitutes = true; })
 # TODO: make TeX fonts visible by fontconfig: it should be enough to install an appropriate file
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 2bdfb28b6737..265f20c784f6 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -23,13 +23,37 @@ let
   # sha1 in base32 was chosen as a compromise between security and length
   fixedHashes = lib.optionalAttrs useFixedHashes fixedHashes';
 
+  # From pkgs/top-level/aliases.nix
+  removeRecurseForDerivations = alias:
+    if alias.recurseForDerivations or false then
+      removeAttrs alias ["recurseForDerivations"]
+    else alias;
+  removeDistribute = alias:
+    if lib.isDerivation alias then
+      lib.dontDistribute alias
+    else alias;
+  checkInPkgs = super: n: alias: if builtins.hasAttr n super
+    then throw "Alias ${n} is still in texlive"
+    else alias;
+  mapAliases = super:
+    let checkInPkgs' = checkInPkgs super; in
+    lib.mapAttrs (n: alias:
+      removeDistribute (removeRecurseForDerivations (checkInPkgs' n alias))
+    );
+
+  warnRenamed = from: to: lib.warn
+    "Obsolete attribute `${from}' is used. It was renamed to `${to}'.";
+
   texliveFinalizer = super:
     super.texlivePackages //
+    mapAliases super {
+      bin = warnRenamed "bin" "texliveBin" super.texliveBin; # added 2020-04-24
+    } //
     super;
 in
 applyOverExtensible texliveFinalizer (makeExtensible (self: {
   # various binaries (compiled)
-  bin = callPackage ./bin.nix {
+  texliveBin = callPackage ./bin.nix {
     inherit (self) combine texlivePackages;
     poppler = poppler_min; # otherwise depend on various X stuff
     ghostscript = ghostscriptX;
@@ -122,7 +146,7 @@ applyOverExtensible texliveFinalizer (makeExtensible (self: {
 
   flattenTexlivePackage = let
     inherit (lib) optional;
-    inherit (self) bin buildTexlivePackage combineTexlivePackages;
+    inherit (self) texliveBin buildTexlivePackage combineTexlivePackages;
   in pname: args:
     let
       version = args.version or (builtins.toString args.revision);
@@ -139,14 +163,14 @@ applyOverExtensible texliveFinalizer (makeExtensible (self: {
           else { inherit pname version; tlType = "run"; })]
         ++ optional (args.sha512 ? doc) (buildTexlivePackageV "doc")
         ++ optional (args.sha512 ? source) (buildTexlivePackageV "source")
-        ++ optional (bin ? ${pname})
-            (bin.${pname} // { inherit pname; tlType = "bin"; })
+        ++ optional (texliveBin ? ${pname})
+            (texliveBin.${pname} // { inherit pname; tlType = "bin"; })
         ++ combineTexlivePackages (args.deps or {});
     };
 
   # function for creating a working environment from a set of TL packages
   combine = callPackage ./combine.nix {
-    inherit (self) bin combineTexlivePackages;
+    inherit (self) texliveBin combineTexlivePackages;
     ghostscript = ghostscriptX; # could be without X, probably, but we use X above
   };
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 999c26e320bd..2067ecde56c6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -591,7 +591,7 @@ mapAliases ({
   procps-ng = procps; # added 2018-06-08
   proj_5 = throw "Proj-5 has been removed from nixpkgs, use proj instead."; # added 2021-04-12
   prometheus-cups-exporter = throw "outdated and broken by design; removed by developer."; # added 2021-03-16
-  pygmentex = texlive.bin.pygmentex; # added 2019-12-15
+  pygmentex = texlive.texliveBin.pygmentex; # added 2019-12-15
   pyload = throw "pyload has been removed from nixpkgs, as it was unmaintained."; # added 2021-03-21
   pyo3-pack = maturin;
   pmenu = throw "pmenu has been removed from nixpkgs, as its maintainer is no longer interested in the package."; # added 2019-12-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61b0646ef9a7..f48fd748e0d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16975,7 +16975,7 @@ in
   });
 
   poppler_min = poppler.override { # TODO: maybe reduce even more
-    # this is currently only used by texlive.bin.
+    # this is currently only used by texlive.texliveBin.
     minimal = true;
     suffix = "min";
   };
