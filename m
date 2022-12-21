From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-support/setup-hooks/generate-ld-cache: init
Date: Wed, 21 Dec 2022 00:14:50 +0000
Message-ID: <207061.patch.ee79e4bc7d62@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061/commits/ee79e4bc7d62293e9351a228695829d116c3cdef
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/generate-ld-cache.sh          | 42 +++++++++++++++++++
 pkgs/stdenv/generic/default.nix               |  3 +-
 2 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/setup-hooks/generate-ld-cache.sh

diff --git a/pkgs/build-support/setup-hooks/generate-ld-cache.sh b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
new file mode 100644
index 000000000000..56cefd34eb8b
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
@@ -0,0 +1,42 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=('if [ -z "${dontGenerateLDCache-}" ]; then generateLDCache "$prefix"; fi')
+
+generateLDCache() {
+    local dir="$1"
+    [ -e "$dir" ] || return 0
+
+    echo "generating LD cache for ELF executables in $dir"
+
+    declare -a libDirs
+
+    local i
+    while IFS= read -r -d $'\0' i; do
+        if [[ "$i" =~ .build-id ]]; then continue; fi
+        if ! isELF "$i"; then continue; fi
+
+        local lib
+        while IFS= read -r lib; do
+            lib="$(echo -n "$lib" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' | cut -d ' ' -f 3)"
+            if [ -n "$lib" ]; then
+                echo "found lib: $lib"
+
+                local dir="$(dirname "$lib")"
+
+                if [[ ! " ${libDirs[*]} " =~ " $dir " ]]; then
+                    libDirs+=("$dir")
+                fi
+            fi
+        done < <(ldd "$i")
+    done < <(find "$dir" -mindepth 2 -maxdepth 2 -type f -print0) # we only want $dir/x/y, not $dir/x/y/z or $dir/x
+
+    (( ${#libDirs[@]} != 0 )) || return 0
+
+    echo "found lib dirs: ${libDirs[*]}"
+
+    mkdir -p "$out/etc"
+
+    echo "$(IFS=$'\n'; echo "${libDirs[*]}")" > "$TMPDIR/ld.so.conf"
+
+    ldconfig -f "$TMPDIR/ld.so.conf" -C "$out/etc/ld.so.cache" || echo "failed to generate LD cache"
+}
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index cf194be92bd7..76ab7d44f35b 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -71,7 +71,8 @@ let
       ../../build-support/setup-hooks/reproducible-builds.sh
       ../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
       ../../build-support/setup-hooks/strip.sh
-    ] ++ lib.optionals hasCC [ cc ];
+    ] ++ lib.optionals hostPlatform.isLinux [ ../../build-support/setup-hooks/generate-ld-cache.sh ]
+      ++ lib.optionals hasCC [ cc ];
 
   defaultBuildInputs = extraBuildInputs;
 
