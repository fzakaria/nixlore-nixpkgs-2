From: "iko" <ilyakooo0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] runLaTeX: fixed empty table of contents + refactor.
Date: Wed, 18 Nov 2020 16:37:16 +0000
Message-ID: <104185.patch.5fa5eeb5564f@nixpkgs.nixlore.dev>
In-Reply-To: <104185@nixpkgs.nixlore.dev>
References: <104185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185/commits/5fa5eeb5564f37b9f27d81aa09ea98e23d3e358b
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a simple LaTeX document without bibTeX with a table of contents yielded a document with an empty table of contents since LaTeX was only run once
---
 pkgs/tools/typesetting/tex/nix/run-latex.sh | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/nix/run-latex.sh b/pkgs/tools/typesetting/tex/nix/run-latex.sh
index 7a5767f9c063..bafa9ee4a45d 100644
--- a/pkgs/tools/typesetting/tex/nix/run-latex.sh
+++ b/pkgs/tools/typesetting/tex/nix/run-latex.sh
@@ -41,7 +41,10 @@ showError() {
     exit 1
 }
 
+pass=1
+
 runLaTeX() {
+    echo "PASS $pass..."
     if ! $latex $latexFlags $rootName >$tmpFile 2>&1; then showError; fi
     runNeeded=
     if fgrep -q \
@@ -51,6 +54,8 @@ runLaTeX() {
         "$tmpFile"; then
         runNeeded=1
     fi
+    echo
+    ((pass=pass+1))
 }
 
 echo
@@ -61,10 +66,7 @@ if test -n "$copySources"; then
 fi
 
 
-echo "PASS 1..."
 runLaTeX
-echo
-
 
 for auxFile in $(find . -name "*.aux"); do
     # Run bibtex to process all bibliographies.  There may be several
@@ -89,11 +91,8 @@ for auxFile in $(find . -name "*.aux"); do
     fi
 done
 
-
 if test "$runNeeded"; then
-    echo "PASS 2..."
     runLaTeX
-    echo
 fi
 
 
@@ -105,20 +104,14 @@ if test -f $rootNameBase.idx; then
     makeindex $makeindexFlags $rootNameBase.idx
     runNeeded=1
     echo
-fi    
+fi
 
 
-if test "$runNeeded"; then
-    echo "PASS 3..."
-    runLaTeX
-    echo
-fi
+runLaTeX
 
 
 if test "$runNeeded"; then
-    echo "PASS 4..."
     runLaTeX
-    echo
 fi
 
 
