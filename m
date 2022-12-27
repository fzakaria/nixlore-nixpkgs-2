From: "Aaron Ecay" <aaronecay@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: mitigate data loss issues when resuming from hibernation
Date: Tue, 27 Dec 2022 23:13:37 +0000
Message-ID: <208037.patch.345618de261d@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037/commits/345618de261dae7f5f89122b2be8c251503cebe2
X-GitHub-Login: aecay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 7861a4b946b4..1bcfd6ccba93 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -607,7 +607,7 @@ in
             $out/bin/zfs --help >/dev/null 2>&1
             $out/bin/zpool --help >/dev/null 2>&1
           '';
-        postDeviceCommands = mkIf (!config.boot.initrd.systemd.enable) (concatStringsSep "\n" ([''
+        postResumeCommands = mkIf (!config.boot.initrd.systemd.enable) (concatStringsSep "\n" ([''
             ZFS_FORCE="${optionalString cfgZfs.forceImportRoot "-f"}"
           ''] ++ [(importLib {
             # See comments at importLib definition.
