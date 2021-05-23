From: "Andrew Brooks" <andrew.brooks@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] xconq: Simplify package with tcl.tclPackageHook
Date: Sun, 23 May 2021 02:27:29 +0000
Message-ID: <124095.patch.a4f54890d563@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095/commits/a4f54890d5639a84ef8352bcd51b186473a416a6
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xconq/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/games/xconq/default.nix b/pkgs/games/xconq/default.nix
index 8f4366fbcb87..6d7c9f4e6fbb 100644
--- a/pkgs/games/xconq/default.nix
+++ b/pkgs/games/xconq/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ cpio xorgproto libX11 libXmu libXaw libXt tcl tk libXext
-    fontconfig makeWrapper ];
+    fontconfig makeWrapper tcl.tclPackageHook ];
 
   configureFlags = [
     "--enable-alternate-scoresdir=scores"
@@ -39,12 +39,6 @@ stdenv.mkDerivation rec {
     sed -re 's@MediumBlue@LightBlue@g' -i tcltk/tkconq.tcl
   '';
 
-  postInstall = ''
-    for file in $out/bin/*; do
-      wrapProgram $file --prefix TCLLIBPATH ' ' "${tk}/lib"
-    done
-  '';
-
   meta = with lib; {
     description = "A programmable turn-based strategy game";
     maintainers = with maintainers; [ raskin ];
