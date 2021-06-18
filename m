From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP libvirtd group warning
Date: Fri, 18 Jun 2021 15:02:16 +0000
Message-ID: <127364.patch.70ade2f655f2@nixpkgs.nixlore.dev>
In-Reply-To: <127364@nixpkgs.nixlore.dev>
References: <127364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127364/commits/70ade2f655f2945153af8457e67e4dc4d3160977
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index ccdad1b1131f..29dcda189f69 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -164,7 +164,13 @@ in {
 
     boot.kernelModules = [ "tun" ];
 
-    users.groups.libvirt.gid = config.ids.gids.libvirt;
+    users.groups.libvirt.gid = let id = config.ids.gids.libvirt; in
+      if
+        lib.any
+          (groups: builtins.elem "libvirtd" groups)
+          (lib.mapAttrsToList (name: value: value.extraGroups) users.users)
+      then
+        builtins.trace "warning: the group libvirtd is deprecated, use libvirt instead" id else id;
 
     # libvirtd runs qemu as this user and group by default
     users.extraGroups.qemu-libvirtd.gid = config.ids.gids.qemu-libvirtd;
