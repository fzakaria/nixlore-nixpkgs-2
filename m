From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texlive.combine: don't sort store paths, only select the unique ones
Date: Tue, 05 Oct 2021 14:18:49 +0000
Message-ID: <140619.patch.832c5d5cf334@nixpkgs.nixlore.dev>
In-Reply-To: <140619@nixpkgs.nixlore.dev>
References: <140619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140619/commits/832c5d5cf334115e00fed8a0925e015d92a9f57d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincenzo Mantova <1962985+xworld21@users.noreply.github.com>
---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index e73e6d992b76..9569ec88854f 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -33,11 +33,10 @@ let
       ++ lib.optional (lib.any pkgNeedsRuby splitBin.wrong) ruby;
   };
 
-  sortedByPN = pkgs: lib.sort (a: b: a.pname < b.pname) pkgs;
   sortedUniqueStrings = list: lib.sort (a: b: a < b) (lib.unique list);
 
   mkUniqueOutPaths = pkgs: lib.unique
-    (map (p: p.outPath) (sortedByPN (builtins.filter lib.isDerivation pkgs)));
+    (map (p: p.outPath) (builtins.filter lib.isDerivation pkgs));
 
 in (buildEnv {
   name = "texlive-${extraName}-${bin.texliveYear}${extraVersion}";
