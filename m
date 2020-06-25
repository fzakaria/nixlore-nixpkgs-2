From: "Vincent Breitmoser" <look@my.amazin.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mkFont: initialize mkFont builder
Date: Thu, 25 Jun 2020 21:46:26 +0000
Message-ID: <91518.patch.cbc79c668a7c@nixpkgs.nixlore.dev>
In-Reply-To: <91518@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518/commits/cbc79c668a7cde23e8e14b7708c8d8da80490a81
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mkfont.nix   | 60 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/build-support/mkfont.nix

diff --git a/pkgs/build-support/mkfont.nix b/pkgs/build-support/mkfont.nix
new file mode 100644
index 000000000000..85f67eaab34b
--- /dev/null
+++ b/pkgs/build-support/mkfont.nix
@@ -0,0 +1,60 @@
+{ lib, stdenvNoCC }:
+
+args:
+
+let
+  noUnpackFonts = lib.hasAttr "noUnpackFonts" args && args.noUnpackFonts;
+  hasMultipleSources = lib.hasAttr "srcs" args;
+in
+stdenvNoCC.mkDerivation ({
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = false;
+  dontFixup = true;
+
+  sourceRoot = if noUnpackFonts || hasMultipleSources then "." else null;
+  unpackCmd = if noUnpackFonts then ''
+    filename="$(basename "$(stripHash "$curSrc")")"
+    cp $curSrc "./$filename"
+  '' else null;
+
+  /*
+  installPhase = ''
+    # these come up in some source trees, but are never useful to us
+    find -iname __MACOSX -type d -print0 | xargs -0 rm -rf
+    # find -type f,l
+
+    for pattern in "*.ttf" "*.ttc" "*.ttf" "*.otf" "*.eot" "*.bdf" "*.otb" "*.psf"; do
+      find -ipath "$pattern" | while IFS= read -r filename; do
+        case "$(basename "$filename")" in
+          *.ttf) fontdir=$out/share/fonts/truetype/ ;;
+          *.ttc) fontdir=$out/share/fonts/truetype/ ;;
+          *.ttf) fontdir=$out/share/fonts/truetype/ ;;
+          *.otf) fontdir=$out/share/fonts/opentype/ ;;
+          *.eot) fontdir=$out/share/fonts/eot/ ;;
+          *.bdf) fontdir=$out/share/fonts/misc/ ;;
+          *.otb) fontdir=$out/share/fonts/misc/ ;;
+          *.psf) fontdir=$out/share/consolefonts/ ;;
+          *) echo "File has invalid extension: $filename"; exit 1 ;;
+        esac
+
+        install -v -m644 --target $fontdir -D "$filename"
+      done
+    done
+  '';
+  */
+
+  installPhase = ''
+    # these come up in some source trees, but are never useful to us
+    find -iname __MACOSX -type d -print0 | xargs -0 rm -rf
+    find -type f,l
+
+    find -iname '*.ttc' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/truetype/ -D
+    find -iname '*.ttf' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/truetype/ -D
+    find -iname '*.otf' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/opentype/ -D
+    find -iname '*.bdf' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/misc/ -D
+    find -iname '*.otb' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/misc/ -D
+    find -iname '*.psf' -print0 | xargs -0 -r install -v -m644 --target $out/share/consolefonts/ -D
+  '';
+} // args)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd0797a7efe5..f82f11d3bcee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -437,6 +437,8 @@ in
       inherit kernel firmware rootModules allowMissing;
     };
 
+  mkFont = callPackage ../build-support/mkfont.nix { };
+
   mkShell = callPackage ../build-support/mkshell { };
 
   nixBufferBuilders = import ../build-support/emacs/buffer.nix { inherit (pkgs) lib writeText; inherit (emacsPackages) inherit-local; };
