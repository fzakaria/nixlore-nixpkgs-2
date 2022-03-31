From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't reexec `nixos-rebuild --flake` when host and target systems differ
Date: Thu, 31 Mar 2022 00:28:53 +0000
Message-ID: <166502.patch.8f7debeafaff@nixpkgs.nixlore.dev>
In-Reply-To: <166502@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502/commits/8f7debeafaff06c2a5f039402d207712f2001770
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-rebuild does not work when when building a flake and the host
and target systems are not the same. For example, running the
following on a Darwin system:

    darwin# nixos-rebuild switch --flake ... --build-host linuxhost --target-host linuxhost --config ...

fails with the following error:

    error: a 'x86_64-linux' with features {} is required to build
    '/nix/store/yq1xkqyhb6qh9z4j1bw7b9kdfb0qai2z-nixos-rebuild.drv',
    but I am a 'aarch64-darwin' with features {benchmark,
    big-parallel, nixos-test}

The reason is that nixos-rebuild tries to reexec itself with the newer
version being built. In the example above, it would require
cross-compiling bash and many other tools for Darwin, which would be
problematic for many reasons. Therefore, we simply do not reexec
nixos-rebuild in this case.

Fixes #166499
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 4439487a9301..7f2be152ddb2 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -407,9 +407,12 @@ if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
             SHOULD_REEXEC=1
         fi
     else
-        runCmd nix "${flakeFlags[@]}" build --out-link "${tmpDir}/nixos-rebuild" "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}"
-        if p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
-            SHOULD_REEXEC=1
+        targetSystem=$(runCmd nix eval --raw "$flake#$flakeAttr.pkgs.system")
+        if [[ $(runCmd nix show-config --json | jq -r '.system.value') == $targetSystem ]]; then
+            runCmd nix "${flakeFlags[@]}" build --out-link "${tmpDir}/nixos-rebuild" "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}"
+            if p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
+                SHOULD_REEXEC=1
+            fi
         fi
     fi
 
