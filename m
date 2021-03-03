From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lxd: fixup of 4adcb006
Date: Wed, 03 Mar 2021 00:20:56 +0000
Message-ID: <114925.patch.24e45e308d57@nixpkgs.nixlore.dev>
In-Reply-To: <114925@nixpkgs.nixlore.dev>
References: <114925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114925/commits/24e45e308d577be2ecff3d305282d8bf05607598
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index d686cb503d86..96e8d68ae50e 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -97,7 +97,7 @@ in {
     # does a bunch of unrelated things.
     systemd.tmpfiles.rules = [ "d /var/lib/lxc/rootfs 0755 root root -" ];
 
-    security.apparmor.packages = [ pkgs.lxcPackage ];
+    security.apparmor.packages = [ cfg.lxcPackage ];
     security.apparmor.profiles = [
       "${cfg.lxcPackage}/etc/apparmor.d/lxc-containers"
       "${cfg.lxcPackage}/etc/apparmor.d/usr.bin.lxc-start"
