From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: fetchSubmodules in parallel
Date: Sun, 18 Jun 2023 19:05:02 +0000
Message-ID: <238467.patch.0664ff540e4b@nixpkgs.nixlore.dev>
In-Reply-To: <238467@nixpkgs.nixlore.dev>
References: <238467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238467/commits/0664ff540e4bb2c1c180b2ff4ee35f38410ef9e3
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 60 ++++++++++++++------
 1 file changed, 42 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 1a0b3bc56919..18e4a17292f5 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -205,27 +205,51 @@ checkout_ref(){
 }
 
 # Update submodules
-init_submodules(){
+init_submodules() {
     # Add urls into .git/config file
     clean_git submodule init
 
-    # list submodule directories and their hashes
-    git submodule status |
-    while read -r l; do
-        local hash
-        local dir
-        local name
-        local url
-
-        # checkout each submodule
-        hash=$(echo "$l" | awk '{print $1}' | tr -d '-')
-        dir=$(echo "$l" | sed -n 's/^.[0-9a-f]\+ \(.*[^)]*\)\( (.*)\)\?$/\1/p')
-        name=$(
-            git config -f .gitmodules --get-regexp submodule\..*\.path |
-            sed -n "s,^\(.*\)\.path $dir\$,\\1,p")
-        url=$(git config --get "${name}.url")
-
-        clone "$dir" "$url" "$hash" ""
+    # Create an array to store background process IDs
+    declare -a pids
+
+    # Read submodule status into an array
+    mapfile -t submodule_status < <(git submodule status)
+
+    # Process each submodule in parallel
+    for l in "${submodule_status[@]}"; do
+        (
+            local hash
+            local dir
+            local name
+            local url
+
+            # Checkout each submodule
+            hash=$(echo "$l" | awk '{print $1}' | tr -d '-')
+            dir=$(echo "$l" | sed -n 's/^.[0-9a-f]\+ \(.*[^)]*\)\( (.*)\)\?$/\1/p')
+            name=$(
+                git config -f .gitmodules --get-regexp submodule\..*\.path |
+                sed -n "s,^\(.*\)\.path $dir\$,\\1,p")
+            url=$(git config --get "${name}.url")
+
+            clone "$dir" "$url" "$hash" ""
+        ) &
+
+        # Store the process ID of the background process
+        pids+=($!)
+
+        # Limit the number of concurrent background processes (optional)
+        if (( ${#pids[@]} >= $NIX_BUILD_CORES )); then
+            # Wait for any of the background processes to finish
+            wait -n
+
+            # Remove finished background process IDs from the array
+            pids=("${pids[@]:1}")
+        fi
+    done
+
+    # Wait for all remaining background processes to finish
+    for pid in "${pids[@]}"; do
+        wait "$pid"
     done
 }
 
