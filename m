From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] basic-release-checks: check platforms in parallel
Date: Wed, 22 Dec 2021 21:25:20 +0000
Message-ID: <151830.patch.4ca0356eaa34@nixpkgs.nixlore.dev>
In-Reply-To: <151830@nixpkgs.nixlore.dev>
References: <151830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151830/commits/4ca0356eaa34e00d0e34e953490cd830f2e469fc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spawns one "thread" per platform that does both evals sequentially

Each process needs about ~6G max and we have 3 platforms which means a total
memory usage of 18G which is lower than a full eval (20G).
---
 .../nixpkgs-basic-release-checks.nix          | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/nixpkgs-basic-release-checks.nix b/pkgs/top-level/nixpkgs-basic-release-checks.nix
index 758c8bf06c36..b25f908afabe 100644
--- a/pkgs/top-level/nixpkgs-basic-release-checks.nix
+++ b/pkgs/top-level/nixpkgs-basic-release-checks.nix
@@ -29,30 +29,35 @@ pkgs.runCommand "nixpkgs-release-checks" { src = nixpkgs; buildInputs = [nix]; }
         exit 1
     fi
 
+    platforms=(${pkgs.lib.concatStringsSep " " supportedSystems})
     # Check that all-packages.nix evaluates on a number of platforms without any warnings.
-    for platform in ${pkgs.lib.concatStringsSep " " supportedSystems}; do
+    for platform in ''${platforms[@]} ; do
         header "checking Nixpkgs on $platform"
 
-        nix-env -f $src \
+        (nix-env -f $src \
             --show-trace --argstr system "$platform" \
             --arg config '{ allowAliases = false; }' \
             --option experimental-features 'no-url-literals' \
             -qa --drv-path --system-filter \* --system \
-            "''${opts[@]}" 2>&1 >/dev/null | tee eval-warnings.log
+            "''${opts[@]}" 2>&1 >/dev/null | tee eval-warnings-$platform.log) &
+    done
+    wait
 
-        if [ -s eval-warnings.log ]; then
+    for platform in ''${platforms[@]} ; do
+        if [ -s eval-warnings-$platform.log ]; then
             echo "Nixpkgs on $platform evaluated with warnings, aborting"
             exit 1
         fi
-        rm eval-warnings.log
+        rm eval-warnings-$platform.log
 
-        nix-env -f $src \
+        (nix-env -f $src \
             --show-trace --argstr system "$platform" \
             --arg config '{ allowAliases = false; }' \
             --option experimental-features 'no-url-literals' \
             -qa --drv-path --system-filter \* --system --meta --xml \
-            "''${opts[@]}" > /dev/null
+            "''${opts[@]}" > /dev/null) &
     done
+    wait
 
     touch $out
 ''
