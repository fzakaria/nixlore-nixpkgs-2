From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] texlive: adjust generate-fixed-hashes for use with texlive_latest
Date: Wed, 07 Jun 2023 01:36:57 +0000
Message-ID: <236382.patch.afdc12a15821@nixpkgs.nixlore.dev>
In-Reply-To: <236382@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382/commits/afdc12a15821a04ef80e1b6fd2238780b45dd796
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/generate-fixed-hashes.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
index dedb877448a6..df47eb76daa7 100644
--- a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
+++ b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
@@ -1,11 +1,11 @@
-with import ../../../../.. { };
+{ pkgs ? import ../../../../.. {  }
+, texlive ? pkgs.texlive }:
 
-with lib; let
+with pkgs; with lib; let
   isFod = p: p.tlType != "bin" && isDerivation p;
 
   # ugly hack to extract combine from collection-latexextra, since it is masked by texlive.combine
-  combine = lib.findFirst (p: (lib.head p.pkgs).pname == "combine") { pkgs = [ ]; } (lib.head texlive.collection-latexextra.pkgs).tlDeps;
-  all = filter (p: p ? pkgs) (attrValues (removeAttrs texlive [ "bin" "combine" "combined" "tlpdb" ])) ++ [ combine ];
+  all = filter (p: p ? pkgs) (attrValues texlive.pkgs);
   sorted = sort (a: b: (head a.pkgs).pname < (head b.pkgs).pname) all;
   fods = filter isFod (concatMap (p: p.pkgs or [ ]) all);
 
