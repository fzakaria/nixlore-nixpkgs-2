From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/generations-dir: symlink default to system generation
Date: Sun, 30 Oct 2022 22:34:38 +0000
Message-ID: <198728.patch.bb9b8f648708@nixpkgs.nixlore.dev>
In-Reply-To: <198728@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728/commits/bb9b8f64870856f213e1f261244b5c0f6d496a6d
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to quickly change the default boot profile. The
contents of the 'default' directory are already symlinks, so anything
that can follow symlinks currently should continue to do so.
---
 .../generations-dir/generations-dir-builder.sh     | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
index 1a23a659a86d..926709bd9195 100644
--- a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
+++ b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
@@ -50,6 +50,7 @@ addEntry() {
     local path="$1"
     local generation="$2"
     local outdir=/boot/system-$generation
+    local defaultdir=/boot/default
 
     if ! test -e $path/kernel -a -e $path/initrd; then
         return
@@ -76,12 +77,13 @@ addEntry() {
       cp "$initrd" /boot/nixos-initrd
       cp "$(readlink -f "$path/init")" /boot/nixos-init
 
-      mkdir -p /boot/default
-      # ln -sfT: overrides target even if it exists.
-      ln -sfT $(readlink -f $path) /boot/default/system
-      ln -sfT $(readlink -f $path/init) /boot/default/init
-      ln -sfT $extraLnArgs $initrd /boot/default/initrd
-      ln -sfT $extraLnArgs $kernel /boot/default/kernel
+      # Clean up the /boot/default directory created by earlier
+      # versions of generations-dir.
+      if test -d $defaultdir -a ! -L $defaultdir; then
+        rm -Rf $defaultdir
+      fi
+
+      ln -sfrT $outdir $defaultdir
     fi
 }
 
