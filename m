From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] auto-multiple-choice: remove obsolete texlive attributes
Date: Thu, 17 Aug 2023 19:55:17 +0000
Message-ID: <249803.patch.137dca82e1ac@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803/commits/137dca82e1ac56d9f369a45b1a21d10d901c0aa9
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/auto-multiple-choice/default.nix             | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
index 24141d3f37aa..2c928b88c066 100644
--- a/pkgs/applications/misc/auto-multiple-choice/default.nix
+++ b/pkgs/applications/misc/auto-multiple-choice/default.nix
@@ -23,7 +23,7 @@
 , poppler
 , auto-multiple-choice
 }:
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation rec {
   pname = "auto-multiple-choice";
   version = "1.5.2";
   src = fetchurl {
@@ -143,11 +143,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     XMLWriter
   ]);
 
-  passthru = {
-    tlType = "run";
-    pkgs = [ finalAttrs.finalPackage.tex ];
-  };
-
   meta = with lib; {
     description = "Create and manage multiple choice questionnaires with automated marking.";
     longDescription = ''
@@ -167,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: rec {
         auto-multiple-choice
         (texlive.combine {
           inherit (pkgs.texlive) scheme-full;
-          inherit auto-multiple-choice;
+          auto-multiple-choice = auto-multiple-choice.tex;
         })
       ];
       </screen>
@@ -180,4 +175,4 @@ stdenv.mkDerivation (finalAttrs: rec {
     maintainers = [ maintainers.thblt ];
     platforms = platforms.all;
   };
-})
+}
