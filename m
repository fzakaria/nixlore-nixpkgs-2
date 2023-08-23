From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] texlive.combine: only derivations under .packages
Date: Wed, 23 Aug 2023 11:49:12 +0000
Message-ID: <250963.patch.62657db38614@nixpkgs.nixlore.dev>
In-Reply-To: <250963@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963/commits/62657db38614020b4acb7b7de18e4cefceb91060
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 8a32657271683..190270b486e38 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -115,7 +115,7 @@ in (buildEnv {
 
   passthru = {
     # This is set primarily to help find-tarballs.nix to do its job
-    packages = pkgList.all;
+    packages = lib.filter lib.isDerivation pkgList.all;
     # useful for inclusion in the `fonts.packages` nixos option or for use in devshells
     fonts = "${texmfroot}/texmf-dist/fonts";
   };
