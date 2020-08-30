From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cut-the-crap: Depend on c2hs
Date: Sun, 30 Aug 2020 15:08:45 +0000
Message-ID: <96681.patch.ff7f281b4e09@nixpkgs.nixlore.dev>
In-Reply-To: <96681@nixpkgs.nixlore.dev>
References: <96681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96681/commits/ff7f281b4e093915997fac92dda6e4bf7fc84e56
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the 1.4.x builds less broken.
I made a 1.4.1 release that also includes the header
files now.

To debug further I need the hackage be regenerated.

The root cause of this breakage is the added dependency of pocketsphinx.
cabal2nix seems to be able to figure that part out,
but not something like c2hs, and I just didn't know header
files wouldn't be included in the sdist. (I though specifying an
include dir was enough).
---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index cff7cc2cd80d..b90f6e6aa944 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -722,6 +722,7 @@ self: super: builtins.intersectAttrs super {
   cut-the-crap =
     let path = pkgs.stdenv.lib.makeBinPath [ pkgs.ffmpeg_3 ];
     in overrideCabal (addBuildTool super.cut-the-crap pkgs.makeWrapper) (_drv: {
+      libraryToolDepends = [ self.c2hs ];
       postInstall = ''
         wrapProgram $out/bin/cut-the-crap \
           --prefix PATH : "${path}"
