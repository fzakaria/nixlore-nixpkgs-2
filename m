From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2.0.4 -> 2.1.0-rc1
Date: Thu, 15 Apr 2021 06:38:58 +0000
Message-ID: <118616.c820158193@nixpkgs.nixlore.dev>
In-Reply-To: <118616@nixpkgs.nixlore.dev>
References: <118616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118616#issuecomment-820158193
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the offender: https://github.com/openzfs/zfs/blob/zfs-2.1.0-rc3/lib/libzfs/libzfs_pool.c#L4806-L4807

ZFS has introduced an new compatibility property (https://github.com/openzfs/zfs/commit/658fb8020f0501435516baeea7004575d640649b) and some predefined feature sets are stored in

1) ZPOOL_SYSCONF_COMPAT_D (eg: /etc/zfs/compatibility.d) or
2) ZPOOL_DATA_COMPAT_D (eg: /usr/share/zfs/compatibility.d).

Both of them are rewritten to `$out/...` in the Nix build.

The problem is that both the `zpool` command in `$out` and `libzfs` in `$lib` use these directories, so it is not possible to put them in either without creating a cycle. To me it looks like we have to give up the `out`/`lib` split.

`grep -r 'COMPAT_D\b'`
```
cmd/zpool/zpool_main.c:             "appropriate file in " ZPOOL_SYSCONF_COMPAT_D " or "
cmd/zpool/zpool_main.c:             ZPOOL_DATA_COMPAT_D ".\n"));
cmd/zpool/zpool_main.c:             ZPOOL_SYSCONF_COMPAT_D " or " ZPOOL_DATA_COMPAT_D ".\n"));
lib/libzfs/libzfs_pool.c: *   1) ZPOOL_SYSCONF_COMPAT_D (eg: /etc/zfs/compatibility.d) or
lib/libzfs/libzfs_pool.c: *   2) ZPOOL_DATA_COMPAT_D (eg: /usr/share/zfs/compatibility.d).
lib/libzfs/libzfs_pool.c:       sdirfd = open(ZPOOL_SYSCONF_COMPAT_D, O_DIRECTORY | O_PATH | O_CLOEXEC);
lib/libzfs/libzfs_pool.c:       ddirfd = open(ZPOOL_DATA_COMPAT_D, O_DIRECTORY | O_PATH | O_CLOEXEC);
include/sys/fs/zfs.h:#define    ZPOOL_SYSCONF_COMPAT_D  SYSCONFDIR "/zfs/compatibility.d"
include/sys/fs/zfs.h:#define    ZPOOL_DATA_COMPAT_D     PKGDATADIR "/compatibility.d"
```
Indeed, getting rid of the `lib` output results in a successful build.

Patch
```patch
From ca2dff5004118cd32986738767a276d7c04f76f4 Mon Sep 17 00:00:00 2001
From: Henri Menke <henri@henrimenke.de>
Date: Thu, 15 Apr 2021 08:49:40 +0200
Subject: [PATCH] zfsUnstable: 2.0.4 -> 2.1.0-rc3

---
 pkgs/os-specific/linux/zfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 15c8df3cb13..845593e2665 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -157,7 +157,7 @@ let
         done
       '';
 
-      outputs = [ "out" ] ++ optionals buildUser [ "lib" "dev" ];
+      outputs = [ "out" ] ++ optionals buildUser [ "dev" ];
 
       passthru = {
         inherit enableMail;
@@ -210,9 +210,9 @@ in {
     kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.12";
 
     # this package should point to a version / git revision compatible with the latest kernel release
-    version = "2.0.4";
+    version = "2.1.0-rc3";
 
-    sha256 = "sha256-ySTt0K3Lc0Le35XTwjiM5l+nIf9co7wBn+Oma1r8YHo=";
+    sha256 = "sha256-ARRUuyu07dWwEuXerTz9KBmclhlmsnnGucfBxxn0Zsw=";
 
     isUnstable = true;
   };
-- 
2.29.3

```
