From: "Louis" <covert8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ceph: update modprobe path
Date: Fri, 09 Dec 2022 16:39:49 +0000
Message-ID: <205330.patch.94f0790b8310@nixpkgs.nixlore.dev>
In-Reply-To: <205330@nixpkgs.nixlore.dev>
References: <205330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205330/commits/94f0790b831011a76fdc749a2b538484240e0776
X-GitHub-Login: covert8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when mounting a cephfs volume it produces the following error:
```
sh: line 1: modprobe: command not found
failed to load ceph kernel module (127)
```
This commit fixes the modprobe pathing.
Reference: https://discourse.nixos.org/t/while-mounting-ceph-filesystem-got-a-modprobe-not-found/23465/6
---
 pkgs/tools/filesystems/ceph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index be7d0dfb3407..d3e4c64443ea 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -181,7 +181,7 @@ in rec {
 
     preConfigure =''
       substituteInPlace src/common/module.c --replace "/sbin/modinfo"  "modinfo"
-      substituteInPlace src/common/module.c --replace "/sbin/modprobe" "modprobe"
+      substituteInPlace src/common/module.c --replace "/sbin/modprobe" "${kmod}/bin/modprobe"
       substituteInPlace src/common/module.c --replace "/bin/grep" "grep"
 
       # install target needs to be in PYTHONPATH for "*.pth support" check to succeed
