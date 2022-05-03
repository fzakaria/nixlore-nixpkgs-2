From: "Klemens Nanni" <klemens@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/filesystems/zfs: Use proper script mode
Date: Tue, 03 May 2022 13:59:38 +0000
Message-ID: <171401.patch.d1754b1ab080@nixpkgs.nixlore.dev>
In-Reply-To: <171401@nixpkgs.nixlore.dev>
References: <171401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171401/commits/d1754b1ab08027265ff7dec1148eebcc6e128080
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tell zpool-list(8) to format output rather than modifying it afterwards.

Furthermore, pool names may contain spaces and would thus break due to
awk(1)'s word splitting.
---
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 08f7fc1eba32..f29c2afa4b26 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -666,7 +666,7 @@ in
           # expand every pool. Otherwise we want to enumerate
           # just the specifically provided list of pools.
           poolListProvider = if cfgExpandOnBoot == "all"
-            then "$(zpool list -H | awk '{print $1}')"
+            then "$(zpool list -H -o name)"
             else lib.escapeShellArgs cfgExpandOnBoot;
         in
         {
