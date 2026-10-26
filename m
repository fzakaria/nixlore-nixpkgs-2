From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/virtualbox: disable hardening for kvm support
Date: Mon, 26 Oct 2026 13:10:38 +0000
Message-ID: <579213.patch.787625c09431@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213/commits/787625c094315419a13b2ed15c22f1d14c950a2b
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-host.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
index 0fb9a76978f3..6d7994b5120b 100644
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -65,6 +65,8 @@ in
         system path get access to the devices exposed by the kernel modules
         instead of all users in the vboxusers group.
 
+        For the KVM build this defaults to false.
+
         ::: {.important}
         Disabling this can put your system's security at risk, as local users
         in the vboxusers group can tamper with the VirtualBox device files.
@@ -155,6 +157,7 @@ in
             message = "VirtualBox KVM only supports standard NAT networking for VMs. Please turn off virtualisation.virtualbox.host.addNetworkInterface.";
           }
         ];
+        virtualisation.virtualbox.host.enableHardening = lib.mkDefault false;
       })
       (lib.mkIf (!cfg.enableKvm) {
         boot.kernelModules = [
