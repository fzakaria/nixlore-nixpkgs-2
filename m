From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: define NIX_MAX_CORES
Date: Mon, 11 Oct 2021 16:22:12 +0000
Message-ID: <141266.patch.81a00013f3f5@nixpkgs.nixlore.dev>
In-Reply-To: <141266@nixpkgs.nixlore.dev>
References: <141266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141266/commits/81a00013f3f5e630b4fde550085a821f0a0ea12d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `build-cores` is less than the number of CPUs, `make -l$NIX_BUILD_CORES`
keeps the remaining CPUs unutilized even when `max-jobs` is greater than 1.
This is good if you want to dedicate those CPUs to something other than Nix
builds, and it is bad if you want to balance `build-cores` with `max-jobs` to
maximize utilization of the system without overloading it. To achieve the latter
goal `make -l` should be given the optimal load average which is now available
in `$NIX_MAX_CORES`.

The implementation mirrors Ninja:
https://github.com/ninja-build/ninja/blob/e234a7bd/src/ninja.cc#L222-L233
https://github.com/ninja-build/ninja/blob/e234a7bd/src/util.cc#L473-L481

Co-authored-by: Orivej Desh <orivej@gmx.fr>
---
 pkgs/stdenv/generic/setup.sh | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index f90d9020f89f..e085cd90b52c 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -659,14 +659,30 @@ unset _XDG_DATA_DIRS
 export NIX_INDENT_MAKE=1
 
 
+# Guess the optimal parallelism using the same formula as Ninja; return nothing
+# if it can not be determined.  (Note that "make" ignores "-l" without value.)
+guessParallelism() {
+    local n
+    n=$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc 2>/dev/null || true)
+    if [ "$n" -ge 1 ]; then
+        if [ "$n" -le 2 ]; then
+            echo $((n+1))
+        else
+            echo $((n+2))
+        fi
+    fi
+}
+
+# NIX_MAX_CORES is the optimal load average (when known).
+: "${NIX_MAX_CORES=$(guessParallelism)}"
+
 # Normalize the NIX_BUILD_CORES variable. The value might be 0, which
 # means that we're supposed to try and auto-detect the number of
 # available CPU cores at run-time.
 
 NIX_BUILD_CORES="${NIX_BUILD_CORES:-1}"
 if ((NIX_BUILD_CORES <= 0)); then
-  guess=$(nproc 2>/dev/null || true)
-  ((NIX_BUILD_CORES = guess <= 0 ? 1 : guess))
+  ((NIX_BUILD_CORES = NIX_MAX_CORES <= 0 ? 1 : NIX_MAX_CORES))
 fi
 export NIX_BUILD_CORES
 
