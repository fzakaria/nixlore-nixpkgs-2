From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/generations-dir: add copyDefault option
Date: Sun, 30 Oct 2022 22:34:39 +0000
Message-ID: <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
In-Reply-To: <198728@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728/commits/0fd9962b39915dc34599f7fc5e5f07467531ba4e
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an option to suppress the second full copy of the default profile
files (kernel, initrd, init) made in /boot.
---
 .../generations-dir-builder.sh                |  8 ++++---
 .../generations-dir/generations-dir.nix       | 21 ++++++++++++++++++-
 2 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
index 926709bd9195..56830096a52f 100644
--- a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
+++ b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
@@ -73,9 +73,11 @@ addEntry() {
     ln -sf $extraLnArgs $kernel $outdir/kernel
 
     if test $(readlink -f "$path") = "$default"; then
-      cp "$kernel" /boot/nixos-kernel
-      cp "$initrd" /boot/nixos-initrd
-      cp "$(readlink -f "$path/init")" /boot/nixos-init
+      if test -n "@copyDefault@"; then
+        cp "$kernel" /boot/nixos-kernel
+        cp "$initrd" /boot/nixos-initrd
+        cp "$(readlink -f "$path/init")" /boot/nixos-init
+      fi
 
       # Clean up the /boot/default directory created by earlier
       # versions of generations-dir.
diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
index 75d83d3190a3..360c9da34da4 100644
--- a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
+++ b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
@@ -19,7 +19,7 @@ let
         pkgs.gnused
         pkgs.gnugrep
       ];
-      inherit (config.boot.loader.generationsDir) copyKernels;
+      inherit (config.boot.loader.generationsDir) copyKernels copyDefault;
     };
   };
 
@@ -58,6 +58,25 @@ in
         '';
       };
 
+      copyDefault = mkOption {
+        default = true;
+        type = types.bool;
+        description = ''
+          Whether to copy the default system profile boot files to a second set
+          of files in `/boot` (`nixos-kernel`, `nixos-initrd`, `nixos-init`).
+
+          Disable this option to save space on the `/boot` partition if your
+          boot loader can follow the `default` symlink.
+
+          If you previously enabled this option, you need to clean up the old
+          files manually:
+
+          ```
+          rm -vf /boot/nixos-{kernel,initrd,init}
+          ```
+        '';
+      };
+
     };
 
   };
