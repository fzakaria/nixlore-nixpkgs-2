From: "iko" <ilyakooo0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] runLaTeX: add additional pass condition and comments
Date: Wed, 18 Nov 2020 16:37:17 +0000
Message-ID: <104185.patch.cdf63f308d36@nixpkgs.nixlore.dev>
In-Reply-To: <104185@nixpkgs.nixlore.dev>
References: <104185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185/commits/cdf63f308d3674855f748f5522d930ae909263ae
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/nix/run-latex.sh | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/nix/run-latex.sh b/pkgs/tools/typesetting/tex/nix/run-latex.sh
index bafa9ee4a45d..3f8a16580ea5 100644
--- a/pkgs/tools/typesetting/tex/nix/run-latex.sh
+++ b/pkgs/tools/typesetting/tex/nix/run-latex.sh
@@ -41,9 +41,10 @@ showError() {
     exit 1
 }
 
-pass=1
+pass=0
 
 runLaTeX() {
+    ((pass=pass+1))
     echo "PASS $pass..."
     if ! $latex $latexFlags $rootName >$tmpFile 2>&1; then showError; fi
     runNeeded=
@@ -55,7 +56,6 @@ runLaTeX() {
         runNeeded=1
     fi
     echo
-    ((pass=pass+1))
 }
 
 echo
@@ -106,9 +106,13 @@ if test -f $rootNameBase.idx; then
     echo
 fi
 
-
-runLaTeX
-
+# We check that pass is less than 2 to catch situations where the document is
+# simple enough (no bibtex, etc.) so that it would otherwise require only one
+# pass but also contains a ToC.
+# In essence this check ensures that we do at least two passes on all documents.
+if test "$runNeeded" = 1 -o "$pass" -lt 2 ; then
+    runLaTeX
+fi
 
 if test "$runNeeded"; then
     runLaTeX
