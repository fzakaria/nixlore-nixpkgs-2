From: "Jens Nolte" <jens@nightmarestudio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: Add defaultText for 'boot.zfs.package'-option
Date: Fri, 07 May 2021 08:54:45 +0000
Message-ID: <122001.patch.5b632d846149@nixpkgs.nixlore.dev>
In-Reply-To: <122001@nixpkgs.nixlore.dev>
References: <122001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122001/commits/5b632d84614912c845efb8d9fb546054e54dce0b
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 21c30305188b..376d6530f363 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -103,6 +103,7 @@ in
         readOnly = true;
         type = types.package;
         default = if config.boot.zfs.enableUnstable then pkgs.zfsUnstable else pkgs.zfs;
+        defaultText = "if config.boot.zfs.enableUnstable then pkgs.zfsUnstable else pkgs.zfs";
         description = "Configured ZFS userland tools package.";
       };
 
