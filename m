From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add script for checking unstable version strings
Date: Tue, 04 Jul 2023 06:50:08 +0000
Message-ID: <241428.patch.a3f7ac51b91e@nixpkgs.nixlore.dev>
In-Reply-To: <241428@nixpkgs.nixlore.dev>
References: <241428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241428/commits/a3f7ac51b91ebe669c3489d1a6e32dfaad53ee97
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This script is mainly to address complaints that the new unstable
version format policy makes it difficult for PR reviewers to verify that
an unstable version is correct.
---
 .../coding-conventions.chapter.md             |   2 +
 maintainers/scripts/check-unstable-version.sh | 130 ++++++++++++++++++
 2 files changed, 132 insertions(+)
 create mode 100755 maintainers/scripts/check-unstable-version.sh

diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index 03cd3dd458c8..7f86ee1d442d 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -224,6 +224,8 @@ There are a few naming guidelines:
 
 Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
 
+(Reviewers: you can often check that a package's unstable version is correct, or get a suggestion for what to use instead, by running [`maintainers/scripts/check-unstable-version.sh $PR_NUMBER`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/check-unstable-version.sh). This script isn't foolproof; common sense and this manual take precedence.)
+
 - Dashes in the package `pname` _should_ be preserved in new variable names, rather than converted to underscores or camel cased — e.g., `http-parser` instead of `http_parser` or `httpParser`. The hyphenated style is preferred in all three package names.
 
 - If there are multiple versions of a package, this _should_ be reflected in the variable names in `all-packages.nix`, e.g. `json-c_0_9` and `json-c_0_11`. If there is an obvious “default” version, make an attribute like `json-c = json-c_0_9;`. See also [](#sec-versioning)
diff --git a/maintainers/scripts/check-unstable-version.sh b/maintainers/scripts/check-unstable-version.sh
new file mode 100755
index 000000000000..f0f45b218a1e
--- /dev/null
+++ b/maintainers/scripts/check-unstable-version.sh
@@ -0,0 +1,130 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p git nix
+
+set -eou pipefail
+shopt -s extglob
+
+if [[ "$#" -eq 0 ]]; then
+    echo "Usage: $0 [--in-current-worktree] [PR number] attrPath..." >&2
+    echo "Attribute paths are optional only if PR is specified" >&2
+    exit 1
+fi
+
+nixpkgsRemote=https://github.com/NixOS/nixpkgs.git
+
+inCurrentWorktree=
+if [[ "$1" == --in-current-worktree ]]; then
+    inCurrentWorktree=y
+    shift
+fi
+
+pr=
+if [[ "$1" =~ ^[1-9] ]]; then
+    pr=$1
+    shift
+fi
+attrPaths=("$@")
+
+cleanupHooks=()
+function cleanup {
+    for ((i = ${#cleanupHooks[@]} - 1; i >= 0; i--)); do
+        ${cleanupHooks[$i]}
+    done
+}
+trap cleanup EXIT
+
+function mkWorktree {
+    if [[ "$inCurrentWorktree" ]]; then
+        worktree=$PWD
+    else
+        worktree=$(mktemp -d)
+        cleanupHooks+=(rmWorktree)
+    fi
+}
+
+function rmWorktree {
+    cd
+    rm -rf "$worktree"
+}
+
+function mkGitWorktree {
+    if [[ "$inCurrentWorktree" ]]; then
+        git checkout --quiet --detach "$1"
+        cleanupHooks+=(revertGitCheckout)
+    else
+        git worktree add --quiet -d "$worktree" "$1"
+        cleanupHooks+=(rmGitWorktree)
+    fi
+}
+
+function rmGitWorktree {
+    git worktree remove -f "$worktree"
+}
+
+function revertGitCheckout {
+    git checkout --quiet -
+}
+
+function mkBareSrcDir {
+    bareSrcDir=$(mktemp -u)
+    cleanupHooks+=(rmBareSrcDir)
+}
+
+function rmBareSrcDir {
+    rm -rf "$bareSrcDir"
+}
+
+if [[ "$pr" ]]; then
+    mkWorktree
+    git fetch --quiet "$nixpkgsRemote" "pull/$pr/head"
+    mkGitWorktree FETCH_HEAD
+    cd "$worktree"
+    if [[ "$inCurrentWorktree" ]]; then
+        mkBareSrcDir
+    else
+        mkdir .src
+        bareSrcDir="$worktree/.src"
+    fi
+
+    if [[ "${#attrPaths[@]}" == 0 ]]; then
+        git fetch --quiet "$nixpkgsRemote" master
+        readarray -t attrPaths < <(git log --format=%s FETCH_HEAD..HEAD | cut -s -f1 -d:)
+    fi
+else
+    mkBareSrcDir
+fi
+
+suggestions=
+for attrPath in "${attrPaths[@]}"; do
+    IFS=$'\t' read -r curVer gitRepoUrl rev < <(nix eval --extra-experimental-features nix-command --impure --raw --expr "with import ./. {}; \"\${$attrPath.version}\\t\${$attrPath.src.gitRepoUrl or \"-\"}\\t\${$attrPath.src.rev}\\n\"")
+    if ! [[ "$curVer" =~ unstable ]]; then
+        echo "$attrPath version $curVer is not unstable" >&2
+    elif [[ "$gitRepoUrl" == - ]]; then
+        echo "$attrPath doesn't fetch from a Git repository" >&2
+    else
+        git clone --quiet --bare "$gitRepoUrl" "$bareSrcDir"
+        verPart=$(GIT_DIR=$bareSrcDir git describe --tags --always --candidates=50 "$rev")
+        if [[ "$verPart" =~ - ]]; then
+            verPart=${verPart##*([^0-9])}
+            # Chop the commit abbreviation
+            verPart=${verPart%-*}
+            # Then chop the number of commits since the tag
+            verPart=${verPart%-*}
+        else
+            verPart=0
+        fi
+        datePart=$(GIT_DIR=$bareSrcDir git show -s --format="%cs" "$rev")
+        suggestVer=$verPart-unstable-$datePart
+        if [[ "$curVer" == "$suggestVer" ]]; then
+            echo "$attrPath version $curVer looks correct" >&2
+        else
+            echo "$attrPath version $curVer should perhaps be $suggestVer"
+            suggestions=y
+        fi
+        rm -rf "$bareSrcDir"
+    fi
+done
+
+if [[ "$suggestions" ]]; then
+    exit 2
+fi
