From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lxd: use zfsSupport option to enable zfs
Date: Mon, 22 Feb 2021 05:58:53 +0000
Message-ID: <113973.patch.f90c46d82eae@nixpkgs.nixlore.dev>
In-Reply-To: <113973@nixpkgs.nixlore.dev>
References: <113973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113973/commits/f90c46d82eae64f2c0dbc24c14157cd7b0dd3e73
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index 4b2adf4cc699..dede6283394e 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -100,7 +100,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       after = [ "systemd-udev-settle.service" ];
 
-      path = lib.optional config.boot.zfs.enabled config.boot.zfs.package;
+      path = lib.optional cfg.zfsSupport config.boot.zfs.package;
 
       preStart = ''
         mkdir -m 0755 -p /var/lib/lxc/rootfs
