From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] texlive.combine: replace hyphens.sed with variable
Date: Sun, 02 May 2021 13:32:27 +0000
Message-ID: <121511.patch.2ebd69c64b94@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/2ebd69c64b943fac9b86c3ae3925200a334b5c99
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 24103d450933..9b5bdb9f5b76 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -124,6 +124,11 @@ in (buildEnv {
   (let
     hyphens = with lib; filter (p: p ? executes && any (hasPrefix "AddHyphen") p.executes) pkgList.splitBin.wrong;
     pnames = uniqueStrings (map (p: p.pname) hyphens);
+    sedExprs =
+      # pick up the header
+      "-e '1,/^% from/p;' " +
+      # pick up all sections matching packages that we combine
+      (lib.concatMapStrings (pname: "-e '/^% from ${pname}:$/,/^%/p;' ") pnames);
   in ''
     (
       cd ./share/texmf/tex/generic/config/
@@ -131,14 +136,7 @@ in (buildEnv {
         [ -e $fname ] || continue;
         cnfOrig="$(realpath ./$fname)"
         rm ./$fname
-        cat "$cnfOrig" | sed -n \
-          -e '1,/^% from/p;' \
-      '' +
-      (lib.concatMapStrings (pname: ''
-          -e '/^% from ${pname}:$/,/^%/p;' \
-      '') pnames) +
-      ''
-        > ./$fname
+        cat "$cnfOrig" | sed -n ${sedExprs} > ./$fname
       done
     )
   '') +
