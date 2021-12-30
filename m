From: "yater" <vater@bsd.services>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] create the folder to link init
Date: Thu, 30 Dec 2021 22:28:00 +0000
Message-ID: <152818.patch.c7f23c48d61e@nixpkgs.nixlore.dev>
In-Reply-To: <152818@nixpkgs.nixlore.dev>
References: <152818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152818/commits/c7f23c48d61e717e2ce485e939b0993a99f03a60
X-GitHub-Login: yater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… otherwise you can end up with

ln: failed to create symbolic link '/sbin/init': No such file or directory
Activation script snippet 'installInitScript' failed (1)

https://nixos.wiki/wiki/Talk:Proxmox_Linux_Container#the_folder_.2Fsbin.2F_is_missing
---
 nixos/modules/virtualisation/lxc-container.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index 9816cc2332fb..9cc26874860a 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -157,6 +157,7 @@ in
     users.users.root.initialHashedPassword = mkOverride 150 "";
 
     system.activationScripts.installInitScript = mkForce ''
+      mkdir -p /sbin/
       ln -fs $systemConfig/init /sbin/init
     '';
 
