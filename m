From: "Niklas Gollenstede" <n.gollenstede@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] module/tasks/filesystems/zfs: fix `boot.zfs.requestEncryptionCredentials = [ ]`
Date: Sat, 24 Dec 2022 14:47:51 +0000
Message-ID: <207576.patch.b60b0f2deb84@nixpkgs.nixlore.dev>
In-Reply-To: <207576@nixpkgs.nixlore.dev>
References: <207576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207576/commits/b60b0f2deb8492237b2f3622fb318d1ffbb9d30e
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When requesting the keys for an empty list of pools, return no keys,
not those of all pools.
---
 nixos/modules/tasks/filesystems/zfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 0f14f2b501c2..1ad452c5028e 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -100,6 +100,7 @@ let
   getKeyLocations = pool:
     if isBool cfgZfs.requestEncryptionCredentials
     then "${cfgZfs.package}/sbin/zfs list -rHo name,keylocation,keystatus ${pool}"
+    else if (filter (x: datasetToPool x == pool) cfgZfs.requestEncryptionCredentials) == [ ] then ":"
     else "${cfgZfs.package}/sbin/zfs list -Ho name,keylocation,keystatus ${toString (filter (x: datasetToPool x == pool) cfgZfs.requestEncryptionCredentials)}";
 
   createImportService = { pool, systemd, force, prefix ? "" }:
