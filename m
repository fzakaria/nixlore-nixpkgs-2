From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghostscript: remove dvipdf wrapper
Date: Thu, 16 Feb 2023 17:15:33 +0000
Message-ID: <216666.patch.9b2b680c4f27@nixpkgs.nixlore.dev>
In-Reply-To: <216666@nixpkgs.nixlore.dev>
References: <216666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216666/commits/9b2b680c4f27945337a92c94170a4f32f33b4982
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@apfelkuchen6 points out that “dvips looks up font files (and other
external files) using kpathsea and embeds them into the ps output.
But if you take dvips from such a minimal texlive installation, this
font lookup will always fail”. Since it is also ridiculous to use
texlive.combined.scheme-full, we do not wrap dvips and leaves the users
to provide their own dvips.
---
 pkgs/misc/ghostscript/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index bc83b5d0f6ca..b3a9d4b97082 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -40,7 +40,6 @@
 , gnused
 , which
 , gawk
-, texlive
 }:
 
 let
@@ -64,7 +63,6 @@ let
       mv -v * "$out/"
     '';
   };
-  dvips = texlive.combine { inherit (texlive) scheme-infraonly dvips; };
 
 in
 stdenv.mkDerivation rec {
@@ -163,8 +161,6 @@ stdenv.mkDerivation rec {
       --replace "PATH=/bin:/usr/bin:/usr/ucb:/usr/etc" ""
     wrapProgram $out/bin/unix-lpr.sh --prefix PATH : ${lib.makeBinPath [ coreutils gnused ]}:$out/bin
 
-    wrapProgram $out/bin/dvipdf --prefix PATH : ${lib.makeBinPath [ coreutils dvips ]}:$out/bin
-
   '' + lib.optionalString stdenv.isDarwin ''
     install_name_tool -change libgs.dylib.$dylib_version $out/lib/libgs.dylib.$dylib_version $out/bin/gs
   '';
