From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: workaround pending #192668
Date: Thu, 05 Jan 2023 11:27:41 +0000
Message-ID: <209148.patch.03feee410573@nixpkgs.nixlore.dev>
In-Reply-To: <209148@nixpkgs.nixlore.dev>
References: <209148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209148/commits/03feee4105732f93c62a1c2e590f4e1bb7f8c7eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent ISO image build failures, we must include powerpc64le in
badPlatforms until one of these things happens:

  1. `linux-kernels.nix` sets `linux_default` to 5.19 or later

  2. #192668 is merged

This is a stopgap measure in the meantime.
---
 pkgs/os-specific/linux/zfs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index eb4e8875f042..2a9b039c3c5f 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -203,6 +203,10 @@ let
         changelog = "https://github.com/openzfs/zfs/releases/tag/zfs-${version}";
         license = lib.licenses.cddl;
         platforms = lib.platforms.linux;
+        badPlatforms = lib.optionals (kernel == null || kernel.kernelOlder "5.19") [
+          # can be removed if/when https://github.com/NixOS/nixpkgs/pull/192668 is merged
+          "powerpc64le-linux"
+        ];
         maintainers = with lib.maintainers; [ jcumming jonringer wizeman globin ];
         mainProgram = "zfs";
         # If your Linux kernel version is not yet supported by zfs, try zfsUnstable.
