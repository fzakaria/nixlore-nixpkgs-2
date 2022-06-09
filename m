From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: Build cmake packages directly from nix store
Date: Thu, 09 Jun 2022 13:55:16 +0000
Message-ID: <177036.patch.163d03f364b9@nixpkgs.nixlore.dev>
In-Reply-To: <177036@nixpkgs.nixlore.dev>
References: <177036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177036/commits/163d03f364b9ec2d40246508aea804d3a3265fb1
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of looking for source files in `/build/`, cmake will now look in
the nix store for the source files, making the copy unneccessary.

This improves the debugging for packages in the nix store significantly.
Previously, line information produced by for the file `src/main.c` would
end up pointing at the file `/build/src/main.c`, which gdb cannot find.
With this patch, line information will instead point at
`/nix/store/<somehash>-source/src/main.c`, which may be preserved after
the build has been completed.
---
 pkgs/development/tools/build-managers/cmake/setup-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index 89e8e0e197a0..63ab4b46e845 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -24,10 +24,10 @@ cmakeConfigurePhase() {
         fixCmakeFiles .
     fi
 
+    cmakeDir=${cmakeDir:-${src}}
     if [ -z "${dontUseCmakeBuildDir-}" ]; then
         mkdir -p build
         cd build
-        cmakeDir=${cmakeDir:-..}
     fi
 
     if [ -z "${dontAddPrefix-}" ]; then
@@ -119,7 +119,7 @@ cmakeConfigurePhase() {
 
     echo "cmake flags: $cmakeFlags ${cmakeFlagsArray[@]}"
 
-    cmake ${cmakeDir:-.} $cmakeFlags "${cmakeFlagsArray[@]}"
+    cmake ${cmakeDir} $cmakeFlags "${cmakeFlagsArray[@]}"
 
     if ! [[ -v enableParallelBuilding ]]; then
         enableParallelBuilding=1
