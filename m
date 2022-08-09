From: "Paul Haerle" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs: Make zpool available for zpool-expand-pools
Date: Tue, 09 Aug 2022 22:53:49 +0000
Message-ID: <185849.patch.ce3dfc768a68@nixpkgs.nixlore.dev>
In-Reply-To: <185849@nixpkgs.nixlore.dev>
References: <185849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185849/commits/ce3dfc768a688a3b1df55a8321f81d4b61a355aa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...if cfgExpandOnBoot == "all", otherwise it fails during runtime:
```
Aug 06 19:38:05 nixos zpool-expand-pools-start[981]: /nix/store/ka3vivdray82mi9dql12yf258gkw643l-unit-script-zpool-expand-pools-start/bin/zpool-expand-pools-start: line 3: zpool: command not found
```

(cherry picked from commit cc477fb34d8924c88d29e77b5101070c907a7aac)
---
 nixos/modules/tasks/filesystems/zfs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index c8bbfe9769b2..35e3995e874b 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -713,6 +713,8 @@ in
             Type = "oneshot";
             RemainAfterExit = true;
           };
+          
+          path = lib.optionals (cfgExpandOnBoot == "all") [ cfgZfs.package ];
 
           script = ''
             for pool in ${poolListProvider}; do
