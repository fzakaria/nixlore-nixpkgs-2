From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] texlive.combine: generate hyphens.sed only from packages with AddHyphen
Date: Sun, 02 May 2021 13:32:25 +0000
Message-ID: <121511.patch.eacc64775443@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/eacc64775443036d00e16cfaaccfbde950b8f921
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index f553908d9ccb..f13f7a2c0741 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -122,7 +122,8 @@ in (buildEnv {
   '' +
     # now filter hyphenation patterns, in a hacky way ATM
   (let
-    pnames = uniqueStrings (map (p: p.pname) pkgList.splitBin.wrong);
+    hyphens = with lib; filter (p: p ? executes && any (hasPrefix "AddHyphen") p.executes) pkgList.splitBin.wrong;
+    pnames = uniqueStrings (map (p: p.pname) hyphens);
     script =
       writeText "hyphens.sed" (
         # pick up the header
