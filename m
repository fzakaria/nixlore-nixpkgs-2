From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] texlive-bin: 2022 -> 2023
Date: Mon, 20 Mar 2023 06:47:13 +0000
Message-ID: <222142.patch.f097b23be509@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142/commits/f097b23be509857bb2826606e40d7f7deda63896
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 255c208783f9..f2b0ac49960c 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -14,16 +14,17 @@
 let
   withSystemLibs = map (libname: "--with-system-${libname}");
 
-  year = "2022";
+  year = "2023";
   version = year; # keep names simple for now
 
   common = {
     src = fetchurl {
       urls = [
-        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${year}/texlive-${year}0321-source.tar.xz"
-              "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${year}/texlive-${year}0321-source.tar.xz"
+        "ftp://ftp.tug.org/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
+        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
+        "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
       ];
-      hash = "sha256-X/o0heUessRJBJZFD8abnXvXy55TNX2S20vNT9YXm1Y=";
+      hash = "sha256-OHiqDh7QMBwFOw4u5OmtmZxEE0X0iC55vdHI9M6eebk=";
     };
 
     prePatch = ''
@@ -193,7 +194,7 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
   hardeningDisable = [ "format" ];
 
   inherit (core) nativeBuildInputs;
-  buildInputs = core.buildInputs ++ [ core cairo harfbuzz icu graphite2 libX11 ];
+  buildInputs = core.buildInputs ++ [ core cairo harfbuzz icu graphite2 libX11 potrace ];
 
   configureFlags = common.configureFlags
     ++ withSystemLibs [ "kpathsea" "ptexenc" "cairo" "harfbuzz" "icu" "graphite2" ]
@@ -288,6 +289,17 @@ dvisvgm = stdenv.mkDerivation rec {
 
   inherit (common) src;
 
+  # the build system tries to 'make' a vendored copy of potrace even
+  # though we use --with-system-potrace (and there isn't even a Makefile generated for potrace).
+  #
+  # Creating a dummy-Makefile that does nothing is easier than fixing the build system.
+  postPatch = ''
+    cat > texk/dvisvgm/dvisvgm-src/libs/potrace/Makefile <<EOF
+    all:
+    install:
+    EOF
+   '';
+
   preConfigure = "cd texk/dvisvgm";
 
   configureFlags = common.configureFlags
