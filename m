From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems/zfs: load udev rules in stage 1 too
Date: Sun, 06 Aug 2023 01:22:31 +0000
Message-ID: <247431.patch.a1143a8c163a@nixpkgs.nixlore.dev>
In-Reply-To: <247431@nixpkgs.nixlore.dev>
References: <247431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247431/commits/a1143a8c163a60939e8150249b906b93cd550cab
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we were not loading udev rules in stage 1, making
/dev/zfs 0600 by virtue of "default behavior", the problem with this
is that it makes it impossible to use ZFS tooling as a user for no real reason.

Moreover, in systemd pre-v254, the udev rules was probably applied again in stage 2
and made the wrong implementation invisible because no one was running zfsutil
as non-root that early.

We load the udev rules in stage 1 now, too, which is necessary in systemd v254 and more,
otherwise /dev/zfs will be left 0600 instead of 0666.
---
 nixos/modules/tasks/filesystems/zfs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 21d604bee6e3..2f0855d1baad 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -577,6 +577,8 @@ in
       };
 
       boot.initrd = mkIf inInitrd {
+        services.udev.packages = [ cfgZfs.package ]; # /dev/zfs needs to be made 0666 in stage 1.
+
         kernelModules = [ "zfs" ] ++ optional (!cfgZfs.enableUnstable) "spl";
         extraUtilsCommands =
           ''
