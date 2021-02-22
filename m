From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidia_x11: fix sporadic kmalloc crash
Date: Mon, 22 Feb 2021 07:11:18 +0000
Message-ID: <113975.patch.038894f61b74@nixpkgs.nixlore.dev>
In-Reply-To: <113975@nixpkgs.nixlore.dev>
References: <113975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113975/commits/038894f61b745daf74649d718255cc54fa81e44b
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch from Balbir Singh on the NVIDIA developer forums:

  https://forums.developer.nvidia.com/t/455-23-04-page-allocation-failure-in-kernel-module-at-random-points/155250/79

Fixes the issue described at the top of the thread, i.e. intermittent
crashes (kernel BUG) in nvkms_alloc, by replacing the custom logic for switching
between kmalloc() and vmalloc() with direct calls to kvmalloc() on recent
kernels, and similarly for kfree() and vfree() and kvfree().

On older kernels where kvmalloc() and friends are not available, the existing
custom logic is tweaked to fall back to vmalloc() for allocations larger than
PAGE_SIZE, rather than larger than 128k.  But this isn't relevant to NixOS,
since our kernel is already new enough to support kvmalloc() and friends.
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 11 +++--
 .../linux/nvidia-x11/kvmalloc.patch           | 45 +++++++++++++++++++
 2 files changed, 52 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/kvmalloc.patch

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 96f600d211bb..30acf010821a 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -2,10 +2,11 @@
 
 let
 
-generic = args:
-if ((!lib.versionOlder args.version "391")
-    && stdenv.hostPlatform.system != "x86_64-linux") then null
-  else callPackage (import ./generic.nix args) { };
+  generic = args:
+    if ((!lib.versionOlder args.version "391")
+        && stdenv.hostPlatform.system != "x86_64-linux") then null
+    else callPackage (import ./generic.nix args) { };
+
   kernel = callPackage # a hacky way of extracting parameters from callPackage
     ({ kernel, libsOnly ? false }: if libsOnly then { } else kernel) { };
 
@@ -26,6 +27,8 @@ rec {
       sha256_64bit = "0x6w2kcjm5q9z9l6rkxqabway4qq4h3ynngn36i8ky2dpxc1wzfq";
       settingsSha256 = "1hk4yvbb7xhfwm8jiwq6fj5m7vg3w7yvgglhfyhq7bbrlklfb4hm";
       persistencedSha256 = "00mmazv8sy93jvp60v7p954n250f4q3kxc13l4f8fmi28lgv0844";
+
+      patches = [ ./kvmalloc.patch ];
     }
     else legacy_390;
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/kvmalloc.patch b/pkgs/os-specific/linux/nvidia-x11/kvmalloc.patch
new file mode 100644
index 000000000000..c523f9bb5b12
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/kvmalloc.patch
@@ -0,0 +1,45 @@
+diff --git a/kernel/nvidia-modeset/nvidia-modeset-linux.c b/kernel/nvidia-modeset/nvidia-modeset-linux.c
+index ffbbeb9..2302541 100644
+--- a/kernel/nvidia-modeset/nvidia-modeset-linux.c
++++ b/kernel/nvidia-modeset/nvidia-modeset-linux.c
+@@ -21,6 +21,8 @@
+ #include <linux/file.h>
+ #include <linux/list.h>
+ #include <linux/rwsem.h>
++#include <linux/mm.h>
++#include <linux/version.h>
+
+ #include "nvstatus.h"
+
+@@ -169,8 +171,9 @@ static inline void nvkms_write_unlock_pm_lock(void)
+  * are called while nvkms_lock is held.
+  *************************************************************************/
+
+-/* Don't use kmalloc for allocations larger than 128k */
+-#define KMALLOC_LIMIT (128 * 1024)
++#if LINUX_VERSION_CODE < KERNEL_VERSION(4, 12, 0)
++/* Don't use kmalloc for allocations larger than PAGE_SIZE */
++#define KMALLOC_LIMIT (PAGE_SIZE)
+
+ void* NVKMS_API_CALL nvkms_alloc(size_t size, NvBool zero)
+ {
+@@ -197,6 +200,19 @@ void NVKMS_API_CALL nvkms_free(void *ptr, size_t size)
+         vfree(ptr);
+     }
+ }
++#else
++void* NVKMS_API_CALL nvkms_alloc(size_t size, NvBool zero)
++{
++    if (zero)
++        return kvzalloc(size, GFP_KERNEL);
++    return kvmalloc(size, GFP_KERNEL);
++}
++
++void NVKMS_API_CALL nvkms_free(void *ptr, size_t size)
++{
++    kvfree(ptr);
++}
++#endif
+
+ void* NVKMS_API_CALL nvkms_memset(void *ptr, NvU8 c, size_t size)
+ {
