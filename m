From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] texlive.luametatex: init at 2.10.07
Date: Mon, 20 Mar 2023 06:47:16 +0000
Message-ID: <222142.patch.feff12f592e5@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142/commits/feff12f592e57f6d4cbfbed289aab60b174492c6
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason luametatex is not contained in the texlive source tree, so we
need to package it separately. Also note that without luametatex present,
texlive no longer places luatex-context stubs, so without this, there is no
context in texlive.
---
 .../typesetting/tex/texlive/UPGRADING.md      |  7 ++++
 pkgs/tools/typesetting/tex/texlive/bin.nix    | 37 ++++++++++++++++++-
 .../tools/typesetting/tex/texlive/combine.nix | 14 ++++---
 3 files changed, 51 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index acad0646d2b9..5735c22c37be 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -59,6 +59,13 @@ numbers and sha512 hashes) for the selected upstream distribution. Then replace
 The test `pkgs.tests.texlive.tlpdb-nix` verifies that the file `tlpdb.nix`
 in Nixpkgs matches the one that generated from `texlive.tlpdb.xz`.
 
+Finally, the luametatex sources in `bin.nix` need to be updated separately
+as the sources are (at the time of writing) not available in tlnet.  The
+matching version can be determined by running `./luametatex --version` on the
+binary obtained from the tarball in tlnet (like
+https://texlive.info/tlnet-archive/2023/03/21/tlnet/archive/context.x86_64-linux.tar.xz )
+in a FHSEnv or with patchelf.
+
 ### Build packages locally and generate fix hashes
 
 To save disk space and prevent unnecessary rebuilds, texlive packages are built
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index f2b0ac49960c..3acc4404418a 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchurl, fetchpatch, buildPackages
+{ lib, stdenv, fetchurl, fetchpatch, fetchFromGitHub, buildPackages
 , texlive
 , zlib, libiconv, libpng, libX11
 , freetype, gd, libXaw, icu, ghostscript, libXpm, libXmu, libXext
-, perl, perlPackages, python3Packages, pkg-config
+, perl, perlPackages, python3Packages, pkg-config, cmake
 , libpaper, graphite2, zziplib, harfbuzz, potrace, gmp, mpfr
 , brotli, cairo, pixman, xorg, clisp, biber, woff2, xxHash
 , makeWrapper, shortenPerlShebang
@@ -365,6 +365,39 @@ latexindent = perlPackages.buildPerlPackage rec {
   '';
 };
 
+context = stdenv.mkDerivation rec {
+  pname = "texlive-luametatex.bin";
+  version = "2.10.07";
+
+  # When updating, try to change to switch to sources in the
+  # texlive-source-tarball or tlnet, but at the time of writing, the sources are
+  # not distributed with texlive). Also see UPGRADING.md
+  src = fetchFromGitHub {
+    owner = "contextgarden";
+    repo = "luametatex";
+    rev = "v${version}";
+    hash = "sha256-Ysq/6ms42rczyHAlSO8qwfMxCNT1fvO+x8nmkmSZR54=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  postInstall = ''
+     pushd $out/bin
+       ln -s luametatex mtxrun
+       ln -s luametatex context
+     popd
+  '';
+
+  meta = with lib; {
+    description = "minimal tex engine based on luatex";
+    homepage = "https://www.pragma-ade.nl/luametatex-1.htm";
+    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ apfelkuchen6 ];
+  };
+};
+
 
 pygmentex = python3Packages.buildPythonApplication rec {
   pname = "pygmentex";
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 5681d2cd454e..eaa9d906128e 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -286,17 +286,21 @@ in (buildEnv {
       (repstopdf --gscmd echo /dev/null 2>&1 || true) | grep forbidden
     fi
   '' +
+  bin.cleanBrokenLinks +
   # TODO: a context trigger https://www.preining.info/blog/2015/06/debian-tex-live-2015-the-new-layout/
     # http://wiki.contextgarden.net/ConTeXt_Standalone#Unix-like_platforms_.28Linux.2FMacOS_X.2FFreeBSD.2FSolaris.29
 
-  # MkIV uses its own lookup mechanism and we need to initialize
-  # caches for it.
+  # LMTX uses its own lookup mechanism and we need to initialize caches for it.
+  # We also symlink the non-executables context.lua and mtxrun.lua to $out/bin since luametatex requires these locations.
   ''
-    if [[ -e "$out/bin/mtxrun" ]]; then
+    if [[ -e "$out/bin/mtxrun" ]] &&
+       [[ -e "$TEXMFDIST/scripts/context/lua/mtxrun.lua" ]]; then
+      # we intentionally don't use the scripts.lst-mechanism here since we don't want to strip the suffix or wrap the scripts here.
+      # This block must be below bin.cleanBrokenLinks since this would remove the scripts (which don't have +x)
+      ln -s $TEXMFDIST/scripts/context/lua/{context,mtxrun}.lua "$out"/bin
       mtxrun --generate
     fi
-  ''
-    + bin.cleanBrokenLinks +
+  '' +
   # Get rid of all log files. They are not needed, but take up space
   # and render the build unreproducible by their embedded timestamps.
   ''
