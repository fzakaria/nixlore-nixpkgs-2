From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/73] nixos/stage-1: typo fixes
Date: Tue, 10 Aug 2021 21:39:57 +0000
Message-ID: <133431.patch.1077a6e040b4@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431/commits/1077a6e040b445bf3d0854a667a1c03f33aa5c60
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 1 +
 nixos/modules/system/boot/stage-1.nix     | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index ec8860b74249..317583669809 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -232,6 +232,7 @@ done
 mkdir -p /lib
 ln -s @modulesClosure@/lib/modules /lib/modules
 ln -s @modulesClosure@/lib/firmware /lib/firmware
+# see comment in stage-1.nix for explanation
 echo @extraUtils@/bin/modprobe-kernel > /proc/sys/kernel/modprobe
 for i in @kernelModules@; do
     info "loading module $(basename $i)..."
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 5999a993b141..c45857441c6c 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -136,11 +136,11 @@ let
       # because `kmod` isn't linked against `libpthread.so.0` anymore (since
       # it was merged into `libc.so.6` since version `2.34`), but still needs
       # to access it for some reason. This is not an issue in stage-1 itself
-      # because of the  `LD_LIBRARY_PATH`-variable and anytime later because the rpath of
+      # because of the `LD_LIBRARY_PATH`-variable and anytime later because the rpath of
       # kmod/modprobe points to glibc's `$out/lib` where `libpthread.so.6` exists.
       # However, this is a problem when the kernel calls `modprobe` inside
       # the initial ramdisk because it doesn't know about the
-      # `LD_LIbRARY_PATH` and the rpath was nuked.
+      # `LD_LIBRARY_PATH` and the rpath was nuked.
       #
       # Also, we can't use `makeWrapper` here because `kmod` only does
       # `modprobe` functionality if `argv[0] == "modprobe"`.
