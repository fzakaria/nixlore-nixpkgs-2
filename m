From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fixup! texlive: expose executes and postactions in passthru
Date: Sun, 02 May 2021 13:32:26 +0000
Message-ID: <121511.patch.8d3f529d654c@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/8d3f529d654c5b56100f78a7fd66c0aa67d621b4
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 16 ++++++++--------
 pkgs/tools/typesetting/tex/texlive/default.nix |  7 ++++++-
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index f13f7a2c0741..24103d450933 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -124,13 +124,6 @@ in (buildEnv {
   (let
     hyphens = with lib; filter (p: p ? executes && any (hasPrefix "AddHyphen") p.executes) pkgList.splitBin.wrong;
     pnames = uniqueStrings (map (p: p.pname) hyphens);
-    script =
-      writeText "hyphens.sed" (
-        # pick up the header
-        "1,/^% from/p;"
-        # pick up all sections matching packages that we combine
-        + lib.concatMapStrings (pname: "/^% from ${pname}:$/,/^%/p;\n") pnames
-      );
   in ''
     (
       cd ./share/texmf/tex/generic/config/
@@ -138,7 +131,14 @@ in (buildEnv {
         [ -e $fname ] || continue;
         cnfOrig="$(realpath ./$fname)"
         rm ./$fname
-        cat "$cnfOrig" | sed -n -f '${script}' > ./$fname
+        cat "$cnfOrig" | sed -n \
+          -e '1,/^% from/p;' \
+      '' +
+      (lib.concatMapStrings (pname: ''
+          -e '/^% from ${pname}:$/,/^%/p;' \
+      '') pnames) +
+      ''
+        > ./$fname
       done
     )
   '') +
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index a119119d7aad..fba0fd18fe61 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -90,7 +90,12 @@ let
       pkgs =
         [( if (tlpkg ? ${hashAttr.run}) then mkPkgV "run"
             # the fake derivations are used for filtering of hyphenation patterns
-          else { inherit pname version; tlType = "run"; }
+          else ({ inherit pname version; tlType = "run"; } //
+            lib.optionalAttrs (tlpkg ? executes) {
+              inherit (tlpkg) executes;
+            } // lib.optionalAttrs (tlpkg ? postactions) {
+              inherit (tlpkg) postactions;
+            })
         )]
         ++ lib.optional (tlpkg ? ${hashAttr.doc}) (mkPkgV "doc")
         ++ lib.optional (tlpkg ? ${hashAttr.source}) (mkPkgV "source")
