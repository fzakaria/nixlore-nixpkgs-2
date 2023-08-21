From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] texlive: extract generic interface
Date: Mon, 21 Aug 2023 21:39:15 +0000
Message-ID: <250626.patch.d3ffe62e7c92@nixpkgs.nixlore.dev>
In-Reply-To: <250626@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626/commits/d3ffe62e7c921fb80305e6b3047f6fe2369ff928
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This generic interface allows the addition of texlive-2023 without repeating too
much code or case distinctions

TODO: rename default.nix -> generic.nix, stable.nix -> default.nix
This will be done later as this makes rebasing a lot harder
---
 pkgs/tools/typesetting/tex/texlive/bin.nix    | 17 ++----
 .../tools/typesetting/tex/texlive/default.nix | 55 +++----------------
 pkgs/tools/typesetting/tex/texlive/stable.nix | 30 ++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++-
 4 files changed, 50 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/tools/typesetting/tex/texlive/stable.nix

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 2929aef248937..fefaa8cdffe7a 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, fetchpatch, buildPackages
-, bin, combine, pkgs
+, bin, combine, pkgs, src, version
 , zlib, libiconv, libpng, libX11
 , freetype, gd, libXaw, icu, ghostscript, libXpm, libXmu, libXext
 , perl, perlPackages, python3Packages, pkg-config
@@ -7,7 +7,7 @@
 , brotli, cairo, pixman, xorg, clisp, biber, woff2, xxHash
 , makeWrapper, shortenPerlShebang, useFixedHashes, asymptote
 , biber-ms
-}:
+}@args:
 
 # Useful resource covering build options:
 # http://tug.org/texlive/doc/tlbuild.html
@@ -15,21 +15,14 @@
 let
   withSystemLibs = map (libname: "--with-system-${libname}");
 
-  year = toString ((import ./tlpdb.nix)."00texlive.config").year;
-  version = year; # keep names simple for now
+  version = toString args.version.texliveYear; # keep names simple for now
 
   # detect and stop redundant rebuilds that may occur when building new fixed hashes
   assertFixedHash = name: src:
     if ! useFixedHashes || src ? outputHash then src else throw "The TeX Live package '${src.pname}' must have a fixed hash before building '${name}'.";
 
   common = {
-    src = fetchurl {
-      urls = [
-        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${year}/texlive-${year}0321-source.tar.xz"
-              "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${year}/texlive-${year}0321-source.tar.xz"
-      ];
-      hash = "sha256-X/o0heUessRJBJZFD8abnXvXy55TNX2S20vNT9YXm1Y=";
-    };
+    inherit src;
 
     prePatch = ''
       for i in texk/kpathsea/mktex*; do
@@ -77,7 +70,7 @@ let
 in rec { # un-indented
 
 inherit (common) cleanBrokenLinks;
-texliveYear = year;
+texliveYear = version;
 
 
 core = stdenv.mkDerivation rec {
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 567ee35d09eb3..d188bed177d3d 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -7,43 +7,15 @@
 , recurseIntoAttrs
 , fetchurl, runCommand
 , ghostscript_headless, harfbuzz
-, useFixedHashes ? true
+, tlpdb, tlpdbxzHash, src, version, mirrors, useFixedHashes ? true, fixedHashes ? {}
 }:
 let
-  tlpdb = import ./tlpdb.nix;
-
-  version = {
-    # day of the snapshot being taken
-    year = "2023";
-    month = "03";
-    day = "19";
-    # TeX Live version
-    texliveYear = 2022;
-    # final (historic) release or snapshot
-    final = true;
-  };
-
-  # The tarballs on CTAN mirrors for the current release are constantly
-  # receiving updates, so we can't use those directly. Stable snapshots
-  # need to be used instead. Ideally, for the release branches of NixOS we
-  # should be switching to the tlnet-final versions
-  # (https://tug.org/historic/).
-  mirrors = with version; lib.optionals final  [
-    # tlnet-final snapshot; used when texlive.tlpdb is frozen
-    # the TeX Live yearly freeze typically happens in mid-March
-    "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString texliveYear}/tlnet-final"
-    "ftp://tug.org/texlive/historic/${toString texliveYear}/tlnet-final"
-  ] ++ [
-    # daily snapshots hosted by one of the texlive release managers;
-    # used for non-final snapshots and as fallback for final snapshots that have not reached yet the historic mirrors
-    # please note that this server is not meant for large scale deployment and should be avoided on release branches
-    # https://tug.org/pipermail/tex-live/2019-November/044456.html
-    "https://texlive.info/tlnet-archive/${year}/${month}/${day}/tlnet"
-  ];
+  # the "texlive-specific" arguments passed to this function.
+  args = { inherit tlpdb tlpdbxzHash src version mirrors useFixedHashes fixedHashes; };
 
   tlpdbxz = fetchurl {
     urls = map (up: "${up}/tlpkg/texlive.tlpdb.xz") mirrors;
-    hash = "sha256-vm7DmkH/h183pN+qt1p1wZ6peT2TcMk/ae0nCXsCoMw=";
+    hash = tlpdbxzHash;
   };
 
   tlpdbNix = runCommand "tlpdb.nix" {
@@ -54,26 +26,17 @@ let
     xzcat "$tlpdbxz" | sed -rn -f "$tl2nix" | uniq > "$out"
   '';
 
-  # map: name -> fixed-output hash
-  fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixed-hashes.nix);
-
-  tlpdbVersion = tlpdb."00texlive.config";
-
-  assertions = with lib;
-    assertMsg (tlpdbVersion.year == version.texliveYear) "TeX Live year in texlive does not match tlpdb.nix, refusing to evaluate" &&
-    assertMsg (tlpdbVersion.frozen == version.final) "TeX Live final status in texlive does not match tlpdb.nix, refusing to evaluate";
+  assertions = let tlpdbVersion = tlpdb."00texlive.config"; in
+    lib.assertMsg (tlpdbVersion.year == version.texliveYear) "TeX Live year in texlive does not match tlpdb.nix, refusing to evaluate" &&
+    lib.assertMsg (tlpdbVersion.frozen == version.final) "TeX Live final status in texlive does not match tlpdb.nix, refusing to evaluate";
 
   # the function defining the recursive attribute set that eventually makes up the texlive scope
   addPackages = self:
     let
-      callPackage = self.newScope {
+      callPackage = self.newScope (args // {
         ghostscript = ghostscript_headless;
         harfbuzz = harfbuzz.override { withIcu = true; withGraphite2 = true; };
-        inherit useFixedHashes;
-        # make the tlpdb used by callPackage the "source" tlpdb above, not the one in the scope
-        # TODO: rename one of them to make things less confusing
-        inherit tlpdb;
-      };
+      });
     in  {
       inherit callPackage;
 
diff --git a/pkgs/tools/typesetting/tex/texlive/stable.nix b/pkgs/tools/typesetting/tex/texlive/stable.nix
new file mode 100644
index 0000000000000..1da841870d3d6
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/texlive/stable.nix
@@ -0,0 +1,30 @@
+{ callPackage, lib, fetchurl, useFixedHashes ? true, fetchpatch }:
+lib.makeOverridable callPackage ./. rec {
+  version = {
+    texliveYear = 2022;
+    final = true;
+  };
+
+  mirrors = with version; [
+    # tlnet-final snapshot; used when texlive.tlpdb is frozen
+    # the TeX Live yearly freeze typically happens in mid-March
+    "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString texliveYear}/tlnet-final"
+    "ftp://tug.org/texlive/historic/${toString texliveYear}/tlnet-final"
+    # mostly just kept to prevent rebuilds :)
+    "https://texlive.info/tlnet-archive/2023/03/19/tlnet"
+  ];
+
+  src = with version; fetchurl {
+    urls = [
+      "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString texliveYear}/texlive-${toString texliveYear}0321-source.tar.xz"
+      "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${toString texliveYear}/texlive-${toString texliveYear}0321-source.tar.xz"
+    ];
+    hash = "sha256-X/o0heUessRJBJZFD8abnXvXy55TNX2S20vNT9YXm1Y=";
+  };
+
+  tlpdb = import ./tlpdb.nix;
+  tlpdbxzHash = "sha256-vm7DmkH/h183pN+qt1p1wZ6peT2TcMk/ae0nCXsCoMw=";
+
+  fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixed-hashes.nix);
+  inherit useFixedHashes;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df11cbca064b4..95ffd203e7d98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5373,7 +5373,12 @@ with pkgs;
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
 
   # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
-  texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive { });
+  texlive = recurseIntoAttrs
+    # callPackage is not used here in order not to override the override-attribute
+    # from makeOverridable in stable.nix
+    (import ../tools/typesetting/tex/texlive/stable.nix {
+    inherit (__splicedPackages) callPackage lib fetchurl fetchpatch;
+  });
 
   fop = callPackage ../tools/typesetting/fop {
     jdk = openjdk8;
