From: "Norman Gray" <gray@nxg.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond: adjust fontconfig on macOS
Date: Tue, 02 May 2023 10:46:00 +0000
Message-ID: <229456.patch.307b9d573003@nixpkgs.nixlore.dev>
In-Reply-To: <229456@nixpkgs.nixlore.dev>
References: <229456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229456/commits/307b9d57300302021e06ff6b9f9a2cafb0f37a58
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses issue #209525.  The code changes are from @yurrriq.
---
 pkgs/misc/lilypond/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 759ecdc68e4d..ef861068fa49 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -1,6 +1,7 @@
 { stdenv, lib, fetchurl, ghostscript, gyre-fonts, texinfo, imagemagick, texi2html, guile
 , python3, gettext, flex, perl, bison, pkg-config, autoreconfHook, dblatex
 , fontconfig, freetype, pango, fontforge, help2man, zip, netpbm, groff
+, freefont_ttf, makeFontsConf
 , makeWrapper, t1utils, boehmgc, rsync
 , texlive, tex ? texlive.combine {
     inherit (texlive) scheme-small lh metafont epsf fontinst;
@@ -62,4 +63,8 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ marcweber yurrriq ];
     platforms = platforms.all;
   };
+
+  FONTCONFIG_FILE = lib.optional stdenv.isDarwin (makeFontsConf {
+    fontDirectories = [ freefont_ttf ];
+  });
 }
