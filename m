From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] tex: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:20 +0000
Message-ID: <146601.patch.8bb6741c2c8a@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/8bb6741c2c8a93dca84b75f62228339004093d61
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/tools/typesetting/tex/nix/animatedot.sh            | 2 ++
 pkgs/tools/typesetting/tex/nix/dot2pdf.sh               | 2 ++
 pkgs/tools/typesetting/tex/nix/dot2ps.sh                | 2 ++
 pkgs/tools/typesetting/tex/nix/find-lhs2tex-includes.sh | 1 +
 pkgs/tools/typesetting/tex/nix/lhs2tex.sh               | 2 ++
 pkgs/tools/typesetting/tex/nix/run-latex.sh             | 2 ++
 6 files changed, 11 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/nix/animatedot.sh b/pkgs/tools/typesetting/tex/nix/animatedot.sh
index 971fed1a6151..26f7d53a2bc2 100644
--- a/pkgs/tools/typesetting/tex/nix/animatedot.sh
+++ b/pkgs/tools/typesetting/tex/nix/animatedot.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 mkdir -p $out
 
 for ((i = 1; i <= $nrFrames; i++)); do
diff --git a/pkgs/tools/typesetting/tex/nix/dot2pdf.sh b/pkgs/tools/typesetting/tex/nix/dot2pdf.sh
index c37e6a9868be..79a25c1b43ab 100644
--- a/pkgs/tools/typesetting/tex/nix/dot2pdf.sh
+++ b/pkgs/tools/typesetting/tex/nix/dot2pdf.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 mkdir -p $out
 
 dot2pdf() {
diff --git a/pkgs/tools/typesetting/tex/nix/dot2ps.sh b/pkgs/tools/typesetting/tex/nix/dot2ps.sh
index 687e6416ddc8..750888aba426 100644
--- a/pkgs/tools/typesetting/tex/nix/dot2ps.sh
+++ b/pkgs/tools/typesetting/tex/nix/dot2ps.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 mkdir -p $out
 
 dot2ps() {
diff --git a/pkgs/tools/typesetting/tex/nix/find-lhs2tex-includes.sh b/pkgs/tools/typesetting/tex/nix/find-lhs2tex-includes.sh
index 2dc12aa517a7..477601778133 100644
--- a/pkgs/tools/typesetting/tex/nix/find-lhs2tex-includes.sh
+++ b/pkgs/tools/typesetting/tex/nix/find-lhs2tex-includes.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 echo '[' > $out
 grep '^%include ' $src | cut -d ' ' -f 2 | sed 's/^\(.*\)$/"\1"/' >> $out
 echo ']' >> $out
diff --git a/pkgs/tools/typesetting/tex/nix/lhs2tex.sh b/pkgs/tools/typesetting/tex/nix/lhs2tex.sh
index 5e930125f875..f72fb77ba06a 100644
--- a/pkgs/tools/typesetting/tex/nix/lhs2tex.sh
+++ b/pkgs/tools/typesetting/tex/nix/lhs2tex.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 mkdir -p $out
 
 mkdir root
diff --git a/pkgs/tools/typesetting/tex/nix/run-latex.sh b/pkgs/tools/typesetting/tex/nix/run-latex.sh
index f49e07676f30..68c5a4d21773 100644
--- a/pkgs/tools/typesetting/tex/nix/run-latex.sh
+++ b/pkgs/tools/typesetting/tex/nix/run-latex.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 mkdir -p $out
 
 export VARTEXFONTS=$TMPDIR/texfonts
