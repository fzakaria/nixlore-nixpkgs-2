From: "Omid Momenzadeh" <omid.mnzadeh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond-with-fonts: fix lilypond not finding its libraries
Date: Mon, 04 Oct 2021 14:43:44 +0000
Message-ID: <140490.patch.d28ef97a10a4@nixpkgs.nixlore.dev>
In-Reply-To: <140490@nixpkgs.nixlore.dev>
References: <140490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140490/commits/d28ef97a10a442c92c53c1f361c85fd0effb64ba
X-GitHub-Login: omidmnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #140152. The fix is inspired by how lilypond-with-fonts was
packaged in v18.09.
---
 pkgs/misc/lilypond/with-fonts.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/lilypond/with-fonts.nix b/pkgs/misc/lilypond/with-fonts.nix
index 47cbb59f2f01..2cfd1519795d 100644
--- a/pkgs/misc/lilypond/with-fonts.nix
+++ b/pkgs/misc/lilypond/with-fonts.nix
@@ -1,4 +1,4 @@
-{ lib, lndir, symlinkJoin, makeWrapper
+{ lib, symlinkJoin, makeWrapper
 , lilypond, openlilylib-fonts
 }:
 
@@ -8,11 +8,10 @@ lib.appendToName "with-fonts" (symlinkJoin {
   paths = [ lilypond ] ++ openlilylib-fonts.all;
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ lndir ];
 
   postBuild = ''
     for p in $out/bin/*; do
-        wrapProgram "$p" --set LILYPOND_DATADIR "$datadir"
+        wrapProgram "$p" --set LILYPOND_DATADIR "$out/share/lilypond/${lilypond.version}"
     done
   '';
 })
