From: "hyperfekt" <git@hyperfekt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: condition mount-pstore.service on unmounted /sys/fs/pstore
Date: Fri, 21 May 2021 15:53:57 +0000
Message-ID: <123902.patch.ef991f9b8bb4@nixpkgs.nixlore.dev>
In-Reply-To: <123902@nixpkgs.nixlore.dev>
References: <123902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123902/commits/ef991f9b8bb4d69fe728d93d0caebc4c8b6d411a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For unknown reasons, switching to a system that first introduces this
service has it fail with /sys/fs/pstore already having been mounted.
---
 nixos/modules/tasks/filesystems.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 24f71d29427f..065d6cc95d18 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -321,6 +321,7 @@ in
             RemainAfterExit = true;
           };
           unitConfig = {
+            ConditionPathIsMountPoint = "!/sys/fs/pstore";
             ConditionVirtualization = "!container";
             DefaultDependencies = false; # needed to prevent a cycle
           };
