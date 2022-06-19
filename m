From: "David Reiss" <dnr@dnr.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] always mkdir again
Date: Sun, 19 Jun 2022 01:21:31 +0000
Message-ID: <178191.patch.87763f281409@nixpkgs.nixlore.dev>
In-Reply-To: <178191@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191/commits/87763f281409e1f66be04bb29ba4537ab1e9dac6
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../generic-extlinux-compatible/extlinux-conf-builder.sh    | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index c458d286749a..d101d59793f3 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -37,9 +37,7 @@ done
 
 [ "$timeout" = "" -o "$default" = "" ] && usage
 
-if [[ -n "@copyKernels@" ]]; then
-    mkdir -p $target/nixos
-fi
+mkdir -p $target/nixos
 mkdir -p $target/extlinux
 
 # Convert a path to a file in the Nix store such as
@@ -55,7 +53,7 @@ declare -A filesCopied
 copyToKernelsDir() {
     local src=$(readlink -f "$1")
     # Don't copy if on same filesystem, just point to the original.
-    if [[ -z "@copyKernels@" && $(stat -f -c %i $src) = $(stat -f -c %i $target/) ]]; then
+    if [[ -z "@copyKernels@" && $(stat -f -c %i $src) = $(stat -f -c %i $target/nixos) ]]; then
         # Replace /nix/store with storePath
         echo "${src/#\/nix\/store/@storePath@}"
         return
