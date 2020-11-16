From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cde-gtk-theme: add ability to override palette
Date: Mon, 16 Nov 2020 18:22:50 +0000
Message-ID: <103980.patch.c6c9632b1a27@nixpkgs.nixlore.dev>
In-Reply-To: <103980@nixpkgs.nixlore.dev>
References: <103980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103980/commits/c6c9632b1a271b681dd2ff21e2b59b8358cf1ed2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/cdetheme/default.nix | 29 ++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/themes/cdetheme/default.nix b/pkgs/data/themes/cdetheme/default.nix
index ae7386047517..81cb2c59759a 100644
--- a/pkgs/data/themes/cdetheme/default.nix
+++ b/pkgs/data/themes/cdetheme/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, fetchFromGitHub, python2Packages }:
+{ stdenv, fetchFromGitHub, python2, xvfb_run
+, palette ? "Broica"
+, numOfColors ? 8 }:
+
+assert numOfColors == 4 || numOfColors == 8;
 
 stdenv.mkDerivation rec {
   pname = "cdetheme";
@@ -11,16 +15,23 @@ stdenv.mkDerivation rec {
     sha256 = "1v5c4db69cmzdci8xxlkx3s3cifg1h5160qq5siwfps0sj7pvggj";
   };
 
-  dontBuild = true;
+  dontInstall = true;
 
-  pythonPath = with python2Packages; [ pyqt4 pillow pyxdg pyyaml ];
-  nativeBuildInputs = with python2Packages; [ python wrapPython ];
+  buildInputs = [
+    (python2.withPackages (pythonPackages: with pythonPackages; [
+      pyqt4 pillow pyxdg pyyaml
+    ]))
+    xvfb_run
+  ];
 
-  installPhase = ''
-    mkdir -p $out/share/themes
-    cp -r cdetheme $out/share/themes
-    patchShebangs $out/share/themes/cdetheme/scripts/switchtheme
-    wrapPythonProgramsIn "$out/share/themes/cdetheme/scripts" "$out $pythonPath"
+  buildPhase = ''
+    export HOME=$(pwd)
+    cd cdetheme/scripts
+    substituteInPlace switchtheme \
+      --replace "Globals.themesrcdir=Globals.themedir" "Globals.themesrcdir='$HOME/cdetheme'" \
+      --replace "Globals.themedir=os.path.join(userhome,'.themes','cdetheme')" "Globals.themedir='$out/share/themes/cdetheme'" \
+      --replace "opts.ncolors=8" ""
+    xvfb-run python ./switchtheme ../palettes/${palette}.dp ${builtins.toString numOfColors} 0 0 false true false
   '';
 
   meta = with stdenv.lib; {
