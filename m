From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghostscript: wrap binaries to add correct PATH
Date: Thu, 16 Feb 2023 17:15:32 +0000
Message-ID: <216666.patch.d157f42be374@nixpkgs.nixlore.dev>
In-Reply-To: <216666@nixpkgs.nixlore.dev>
References: <216666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216666/commits/d157f42be37492c8a6277c8a58cc8187192ca88a
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/default.nix | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 2588e7e9140a..bc83b5d0f6ca 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -34,6 +34,13 @@
 , lilypond
 , pstoedit
 , python3
+
+, makeWrapper
+, coreutils
+, gnused
+, which
+, gawk
+, texlive
 }:
 
 let
@@ -57,6 +64,7 @@ let
       mv -v * "$out/"
     '';
   };
+  dvips = texlive.combine { inherit (texlive) scheme-infraonly dvips; };
 
 in
 stdenv.mkDerivation rec {
@@ -81,7 +89,7 @@ stdenv.mkDerivation rec {
     buildPackages.stdenv.cc
   ];
 
-  nativeBuildInputs = [ pkg-config autoconf zlib ]
+  nativeBuildInputs = [ pkg-config autoconf zlib makeWrapper ]
     ++ lib.optional cupsSupport cups;
 
   buildInputs = [
@@ -139,7 +147,25 @@ stdenv.mkDerivation rec {
 
   # dynamic library name only contains maj.min, eg. '9.53'
   dylib_version = lib.versions.majorMinor version;
-  preFixup = lib.optionalString stdenv.isDarwin ''
+  preFixup = ''
+    for bin in $out/bin/{eps2eps,gsbj,gsdj,gsdj500,gslj,gslp,gsnd,printafm,pphs,pdf2ps} $out/bin/pf* ; do
+      wrapProgram $bin --prefix PATH : ${lib.makeBinPath [ coreutils ]}
+    done
+
+    for bin in $out/bin/ps2* ; do
+      wrapProgram $bin --prefix PATH : ${lib.makeBinPath [ coreutils ]}:$out/bin
+    done
+
+    wrapProgram $out/bin/pdf2dsc --prefix PATH : ${lib.makeBinPath [ coreutils gnused ]}
+    wrapProgram $out/bin/lprsetup.sh --prefix PATH : ${lib.makeBinPath [ coreutils which gawk ]}:$out/bin
+
+    substituteInPlace $out/bin/unix-lpr.sh \
+      --replace "PATH=/bin:/usr/bin:/usr/ucb:/usr/etc" ""
+    wrapProgram $out/bin/unix-lpr.sh --prefix PATH : ${lib.makeBinPath [ coreutils gnused ]}:$out/bin
+
+    wrapProgram $out/bin/dvipdf --prefix PATH : ${lib.makeBinPath [ coreutils dvips ]}:$out/bin
+
+  '' + lib.optionalString stdenv.isDarwin ''
     install_name_tool -change libgs.dylib.$dylib_version $out/lib/libgs.dylib.$dylib_version $out/bin/gs
   '';
 
