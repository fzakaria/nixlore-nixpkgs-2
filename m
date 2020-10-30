From: "Benedikt Morbach" <benedikt.morbach@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fhs-userenv-bubblewrap: Preserve symlinks
Date: Fri, 30 Oct 2020 19:05:50 +0000
Message-ID: <102178.patch.e00c8e351a87@nixpkgs.nixlore.dev>
In-Reply-To: <102178@nixpkgs.nixlore.dev>
References: <102178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102178/commits/e00c8e351a87cdbfa4c1b229dbe4777a9cc97f47
X-GitHub-Login: moben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve top-level symlinks such as /lib -> /usr/lib.

This allows nested containers such as Steam's new runtime to remount
/usr if they need to and then run unmodified binaries that reference
e.g. /lib/ld-linux-x86-64.so.2

Before, we would mount the fully resolved host directory at /lib and
thus the dynamic loader would always be the one from the host filesystem.
---
 .../build-fhs-userenv-bubblewrap/default.nix          | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index 83d5d371b397..f61c93f8f315 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -64,10 +64,14 @@ let
     for i in ${env}/*; do
       path="/''${i##*/}"
       if [[ $path == '/etc' ]]; then
-        continue
+        :
+      elif [[ -L $i ]]; then
+        symlinks="$symlinks --symlink $(readlink $i) $path"
+        blacklist="$blacklist $path"
+      else
+        ro_mounts="$ro_mounts --ro-bind $i $path"
+        blacklist="$blacklist $path"
       fi
-      ro_mounts="$ro_mounts --ro-bind $i $path"
-      blacklist="$blacklist $path"
     done
 
     if [[ -d ${env}/etc ]]; then
@@ -97,6 +101,7 @@ let
       --ro-bind /nix /nix \
       ${etcBindFlags} \
       $ro_mounts \
+      $symlinks \
       "''${auto_mounts[@]}" \
       ${init runScript}/bin/${name}-init ${initArgs}
   '';
