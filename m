From: "Faye Duxovni" <fayed@element.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: common-config.nix: enable FANOTIFY_ACCESS_PERMISSIONS
Date: Tue, 15 Mar 2022 18:02:09 +0000
Message-ID: <164296.patch.e1642afb01af@nixpkgs.nixlore.dev>
In-Reply-To: <164296@nixpkgs.nixlore.dev>
References: <164296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164296/commits/e1642afb01af85c13d3aeb5c0e70840684a03f2a
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for, eg, ClamAV's OnAccessPrevention feature.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 717fdaee72a5..103f6127c659 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -353,7 +353,9 @@ let
     # Filesystem options - in particular, enable extended attributes and
     # ACLs for all filesystems that support them.
     filesystem = {
-      FANOTIFY        = yes;
+      FANOTIFY                    = yes;
+      FANOTIFY_ACCESS_PERMISSIONS = yes;
+
       TMPFS           = yes;
       TMPFS_POSIX_ACL = yes;
       FS_ENCRYPTION   = if (versionAtLeast version "5.1") then yes else whenAtLeast "4.9" (option module);
