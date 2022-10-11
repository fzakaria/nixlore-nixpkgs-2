From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix think-o in last commit
Date: Tue, 11 Oct 2022 12:32:55 +0000
Message-ID: <195521.patch.4c20954e4042@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521/commits/4c20954e4042b613d8bc86ea2b51097c816892eb
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/fhsenv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 6e2e4b0a88fc..f92547b1056b 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -1,4 +1,4 @@
-{ config, lib, writeScript, buildFHSUserEnv, steam, glxinfo-i686
+{ config, lib, writeScript, buildFHSUserEnv, steam, glxinfo-i686, runCommand
 , steam-runtime-wrapped, steam-runtime-wrapped-i686 ? null
 , extraPkgs ? pkgs: [ ] # extra packages to add to targetPkgs
 , extraLibraries ? pkgs: [ ] # extra packages to add to multiPkgs
@@ -43,7 +43,7 @@ let
       ++ lib.optional withPrimus primus
       ++ extraPkgs pkgs;
 
-  fontsPkg = (pkgs.runCommand "share-fonts" { preferLocalBuild = true; } ''
+  fontsPkg = pkgs: (runCommand "share-fonts" { preferLocalBuild = true; } ''
     mkdir -p "$out/share/fonts"
     font_regexp='.*\.\(ttf\|ttc\|otf\|pcf\|pfa\|pfb\|bdf\)\(\.gz\)?'
     find ${toString (extraFonts pkgs)} -regex "$font_regexp" \
@@ -89,7 +89,7 @@ in buildFHSUserEnv rec {
     libGL
     libva
     pipewire.lib
-    fontsPkg
+    (fontsPkg pkgs)
 
     # steamwebhelper
     harfbuzz
