From: "Nicolas Benes" <nb.linux@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: install LFS locally instead of TMPDIR
Date: Thu, 18 Feb 2021 11:26:18 +0000
Message-ID: <113580.patch.edb886737713@nixpkgs.nixlore.dev>
In-Reply-To: <113580@nixpkgs.nixlore.dev>
References: <113580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113580/commits/edb886737713b6cf4bc8de9a825de218312684a6
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git    | 17 ++++++++++++-----
 .../nix-prefetch-scripts/default.nix            |  4 ++--
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 8110d670e41c..00cd6416259d 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -217,6 +217,14 @@ init_submodules(){
     done
 }
 
+# Fetch extra files from LFS
+init_lfs(){
+    # use --local because the nix-builders are $HOME-less
+    clean_git lfs install --local
+    clean_git lfs fetch
+    clean_git lfs checkout
+}
+
 clone(){
     local top=$PWD
     local dir="$1"
@@ -240,6 +248,9 @@ clone(){
     if test -n "$fetchSubmodules"; then
         init_submodules
     fi
+    if test -n "$fetchLFS"; then
+        init_lfs
+    fi
 
     if [ -z "$builder" ] && [ -f .topdeps ]; then
         if tg help &>/dev/null; then
@@ -299,11 +310,6 @@ clone_user_rev() {
     local url="$2"
     local rev="${3:-HEAD}"
 
-    if [ -n "$fetchLFS" ]; then
-        HOME=$TMPDIR
-        git lfs install
-    fi
-
     # Perform the checkout.
     case "$rev" in
         HEAD|refs/*)
@@ -396,6 +402,7 @@ print_results() {
   "date": "$(json_escape "$commitDateStrict8601")",
   "path": "$(json_escape "$finalPath")",
   "$(json_escape "$hashType")": "$(json_escape "$hash")",
+  "fetchLFS": $([[ -n "$fetchLFS" ]] && echo true || echo false),
   "fetchSubmodules": $([[ -n "$fetchSubmodules" ]] && echo true || echo false),
   "deepClone": $([[ -n "$deepClone" ]] && echo true || echo false),
   "leaveDotGit": $([[ -n "$leaveDotGit" ]] && echo true || echo false)
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index a77d0961c843..aca8c2fbb4de 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, makeWrapper, buildEnv
-, breezy, coreutils, cvs, findutils, gawk, git, gnused, mercurial, nix, subversion
+, breezy, coreutils, cvs, findutils, gawk, git, git-lfs, gnused, mercurial, nix, subversion
 }:
 
 let mkPrefetchScript = tool: src: deps:
@@ -28,7 +28,7 @@ let mkPrefetchScript = tool: src: deps:
 in rec {
   nix-prefetch-bzr = mkPrefetchScript "bzr" ../../../build-support/fetchbzr/nix-prefetch-bzr [ breezy ];
   nix-prefetch-cvs = mkPrefetchScript "cvs" ../../../build-support/fetchcvs/nix-prefetch-cvs [ cvs ];
-  nix-prefetch-git = mkPrefetchScript "git" ../../../build-support/fetchgit/nix-prefetch-git [ coreutils findutils gawk git ];
+  nix-prefetch-git = mkPrefetchScript "git" ../../../build-support/fetchgit/nix-prefetch-git [ coreutils findutils gawk git git-lfs ];
   nix-prefetch-hg  = mkPrefetchScript "hg"  ../../../build-support/fetchhg/nix-prefetch-hg   [ mercurial ];
   nix-prefetch-svn = mkPrefetchScript "svn" ../../../build-support/fetchsvn/nix-prefetch-svn [ subversion ];
 
