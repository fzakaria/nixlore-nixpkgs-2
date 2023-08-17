From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] auto-multiple-choice: split tex output and fix wrapper
Date: Thu, 17 Aug 2023 19:55:12 +0000
Message-ID: <249803.patch.bdd3ddf4c79d@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803/commits/bdd3ddf4c79dbc4600845e587121a7a114b598a6
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/auto-multiple-choice/default.nix           | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
index d811540e5894..24141d3f37aa 100644
--- a/pkgs/applications/misc/auto-multiple-choice/default.nix
+++ b/pkgs/applications/misc/auto-multiple-choice/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: rec {
     sha256 = "sha256-AjonJOooSe53Fww3QU6Dft95ojNqWrTuPul3nkIbctM=";
   };
 
+  outputs = [ "out" "man" "tex" ];
+
   # There's only the Makefile
   dontConfigure = true;
 
@@ -49,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     # runtime, AND the path where the actual modules will be stored at
     # build-time.  This has been reported upstream as
     # https://project.auto-multiple-choice.net/issues/872
-    "TEXDIR=/tex/latex/" # what texlive.combine expects
+    "TEXDIR=$(tex)/tex/latex/auto-multiple-choice/" # what texlive.combine expects
     "TEXDOCDIR=/share/doc/texmf/" # TODO where to put this?
     "MAN1DIR=/share/man/man1"
     "DESKTOPDIR=/share/applications"
@@ -67,6 +69,11 @@ stdenv.mkDerivation (finalAttrs: rec {
     "GCC_PP=${stdenv.cc.targetPrefix}c++"
   ];
 
+  # do not prepend TEXDIR with DESTDIR since it is outside of $out
+  preBuild = ''
+    substituteInPlace Makefile --replace '$(DESTDIR)/$(TEXDIR)' '$(TEXDIR)'
+  '';
+
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
@@ -92,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       XMLWriter
     ]}:"$out/share/perl5 \
     --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
-    --set TEXINPUTS ":.:$out/tex/latex"
+    --suffix TEXINPUTS : "$tex//:"
   '';
 
   nativeBuildInputs = [
@@ -138,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: rec {
 
   passthru = {
     tlType = "run";
-    pkgs = [ finalAttrs.finalPackage ];
+    pkgs = [ finalAttrs.finalPackage.tex ];
   };
 
   meta = with lib; {
