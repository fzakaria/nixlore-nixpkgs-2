From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fileSystems: strip trailing slash of mountPoints
Date: Thu, 13 Aug 2020 05:26:57 +0000
Message-ID: <95308.patch.86f71da1b16b@nixpkgs.nixlore.dev>
In-Reply-To: <95308@nixpkgs.nixlore.dev>
References: <95308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95308/commits/86f71da1b16bc713940b311d0618132f0241cb19
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #78951
---
 nixos/modules/tasks/filesystems.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index a055072f9c96..0ac13fc9b543 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -33,6 +33,9 @@ let
         example = "/mnt/usb";
         type = nonEmptyStr;
         description = "Location of the mounted the file system.";
+        # Removes trailing slash from mountPoint so that e.g. /nix/ becomes /nix
+        # See https://github.com/NixOS/nixpkgs/issues/78951
+        apply = path: if path == "/" then path else lib.removeSuffix "/" path;
       };
 
       device = mkOption {
