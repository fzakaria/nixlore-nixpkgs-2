From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-prefetch-git: add iterative shallow clone, fix invalid refspec
Date: Tue, 24 Aug 2021 11:02:13 +0000
Message-ID: <135545.patch.7d62f225679c@nixpkgs.nixlore.dev>
In-Reply-To: <135545@nixpkgs.nixlore.dev>
References: <135545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135545/commits/7d62f225679c2d4506c856e4523fc4ac9e2ae835
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 63 +++++++++++++++++++-
 1 file changed, 62 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 8110d670e41c..65baaf010412 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -72,6 +72,8 @@ for arg; do
             --branch-name) argfun=set_branchName;;
             --deepClone) deepClone=true;;
             --quiet) QUIET=true;;
+            --debug) DEBUG=true;;
+            --trace) TRACE=true;;
             --no-deepClone) deepClone=;;
             --leave-dotGit) leaveDotGit=true;;
             --fetch-lfs) fetchLFS=true;;
@@ -114,7 +116,25 @@ init_remote(){
 # Return the reference of an hash if it exists on the remote repository.
 ref_from_hash(){
     local hash=$1
-    git ls-remote origin | sed -n "\,$hash\t, { s,\(.*\)\t\(.*\),\2,; p; q}"
+    ref=$(git ls-remote origin | sed -n "\,$hash\t, { s,\(.*\)\t\(.*\),\2,; p; q}")
+    # ref may be "ref" (foo-1.2.3) or "annotated ref" (peeled tag, foo-1.2.3^{})
+    if (echo "$ref" | grep '\^{}$' >/dev/null); then return; fi
+    echo "$ref"
+}
+
+debug() {
+    if test -n "$DEBUG"; then
+        echo "$@" >&2
+    fi
+}
+
+# Return the next reference after an hash if it exists on the remote repository.
+next_ref_from_hash(){
+    local hash=$1
+    refs_after="$(git ls-remote origin | awk "/$hash/{found=1} found")"
+    debug "found $(echo "$refs_after" | wc -l | awk '{ print $1 - 1 }') refs after the requested hash"
+    # find next non-annotated ref
+    echo "$refs_after" | grep -v '\^{}$' | head -n1 | cut -d$'\t' -f2
 }
 
 # Return the hash of a reference if it exists on the remote repository.
@@ -149,7 +169,40 @@ checkout_hash(){
         hash=$(hash_from_ref "$ref")
     fi
 
+    next_ref=$(next_ref_from_hash "$hash")
+    debug "checkout_hash: find hash with next_ref=$next_ref"
+
+    local FETCH_LOOP_MAX_DEPTH=1000 # TODO? handle "hash not found" and "max depth reached"
+    local FETCH_LOOP_DEPTH_EXPONENT=1.5 # can be float. growing too fast can be wasteful. maybe grow linearly?
+
+    # shallow clone, iterative shallow clone, full clone
     clean_git fetch ${builder:+--progress} --depth=1 origin "$hash" || \
+    for ((depth=2; depth<FETCH_LOOP_MAX_DEPTH; ))
+    do
+        fetch_output=$(clean_git fetch $builder --progress --depth="$depth" origin "$next_ref" 2>&1 | sed 's/^.*\r//')
+        # --progress: force live output
+        # sed 's/^.*\r//': parse live output. \r = clear line
+        # TODO? allow to see live output with --debug. https://stackoverflow.com/questions/12451278
+
+        debug "fetch_output: $fetch_output :fetch_output"
+        fetch_objects_size=$(echo "$fetch_output" | grep 'Receiving objects: ' | cut -d' ' -f5-6) # sample: 12.06 KiB
+        fetch_objects_speed=$(echo "$fetch_output" | grep 'Receiving objects: ' | cut -d' ' -f8-9 | tr -d ,) # sample: 5.15 MiB/s
+        fetch_objects_num=$(echo "$fetch_output" | grep 'Receiving objects: ' | sed -E 's/^.*?\/([0-9]+)\).*$/\1/') # sample: 12345
+        if [ -z "$fetch_objects_size" ]; then
+            echo "fetch loop: depth $depth: received nothing" # TODO why?
+        else
+            echo "fetch loop: depth $depth: received $fetch_objects_num objects = $fetch_objects_size @ $fetch_objects_speed"
+        fi
+
+        local object_type=$(git cat-file -t "$hash" 2>/dev/null)
+        debug "fetch loop: object_type=$object_type"
+        if [[ "$object_type" == "commit" ]] || [[ "$object_type" == "tree" ]]; then
+            echo "fetch loop: done: found object $hash, type $object_type"
+            break
+        fi
+
+        depth=$(echo "$depth" | awk "{print int(\$1 * $FETCH_LOOP_DEPTH_EXPONENT)}") # depth grows exponentially
+    done || \
     clean_git fetch -t ${builder:+--progress} origin || return 1
 
     local object_type=$(git cat-file -t "$hash")
@@ -361,6 +414,10 @@ quiet_mode() {
     exec 3>&2 2>"$errfile"
 }
 
+trace_mode() {
+    set -o xtrace # print cmds
+}
+
 json_escape() {
     local s="$1"
     s="${s//\\/\\\\}" # \
@@ -412,6 +469,10 @@ if test -n "$QUIET"; then
     quiet_mode
 fi
 
+if test -n "$TRACE"; then
+    trace_mode
+fi
+
 if test -z "$branchName"; then
     branchName=fetchgit
 fi
