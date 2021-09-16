From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: remove isMachO helper function
Date: Thu, 16 Sep 2021 20:58:26 +0000
Message-ID: <138186.patch.f8edf7720d7d@nixpkgs.nixlore.dev>
In-Reply-To: <138186@nixpkgs.nixlore.dev>
References: <138186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138186/commits/f8edf7720d7ddcc1e9c85f9a00f1797b1112fbdf
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 488395c0f80e2863e9cf83ffb029a330c8e19573.

Currently, `nix print-dev-env` fails to execute if this function is present, because of its use of hex literals.
Until this issue (https://github.com/NixOS/nix/issues/5262) is solved, we should revert this to prevent breakage.
---
 pkgs/stdenv/generic/setup.sh | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 4431936e3d40..ec5a5e6dcb9d 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -199,29 +199,6 @@ isELF() {
     if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
 }
 
-# Return success if the specified file is a Mach-O object.
-isMachO() {
-    local fn="$1"
-    local fd
-    local magic
-    exec {fd}< "$fn"
-    read -r -n 4 -u "$fd" magic
-    exec {fd}<&-
-    # https://opensource.apple.com/source/lldb/lldb-310.2.36/examples/python/mach_o.py.auto.html
-    if [[ "$magic" = $'\xfe\xed\xfa\xcf' || "$magic" = $'\xcf\xfa\xed\xfe' ]]; then
-        # MH_MAGIC_64 || MH_CIGAM_64
-        return 0;
-    elif [[ "$magic" = $'\xfe\xed\xfa\xce' || "$magic" = $'\xce\xfa\xed\xfe' ]]; then
-        # MH_MAGIC || MH_CIGAM
-        return 0;
-    elif [[ "$magic" = $'\xca\xfe\xba\xbe' || "$magic" = $'\xbe\xba\xfe\xca' ]]; then
-        # FAT_MAGIC || FAT_CIGAM
-        return 0;
-    else
-        return 1;
-    fi
-}
-
 # Return success if the specified file is a script (i.e. starts with
 # "#!").
 isScript() {
