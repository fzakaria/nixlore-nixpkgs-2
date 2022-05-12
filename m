From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] installation-cd: remove broken virtualbox module
Date: Thu, 12 May 2022 07:37:50 +0000
Message-ID: <172668.patch.3458d4cf89e2@nixpkgs.nixlore.dev>
In-Reply-To: <172668@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668/commits/3458d4cf89e2f789197c7e3dbf2e3fd0f052ba1b
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cd-dvd/installation-cd-graphical-base.nix      | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 9017eab358f0..5bf06cb3d178 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -36,12 +36,14 @@ with lib;
   hardware.pulseaudio.enable = true;
 
   # VM guest additions to improve host-guest interaction
-  services.spice-vdagentd.enable = true;
-  services.qemuGuest.enable = true;
-  virtualisation.virtualbox.guest.enable = true;
-  virtualisation.vmware.guest.enable = true;
-  virtualisation.hypervGuest.enable = true;
-  services.xe-guest-utilities.enable = true;
+  services.spice-vdagentd.enable = mkDefault true;
+  services.qemuGuest.enable = mkDefault true;
+  virtualisation.vmware.guest.enable = mkDefault true;
+  virtualisation.hypervGuest.enable = mkDefault true;
+  services.xe-guest-utilities.enable = mkDefault true;
+  # The VirtualBox guest additions rely on an out-of-tree kernel module
+  # which lags behind kernel releases, potentially causing broken builds.
+  virtualisation.virtualbox.guest.enable = mkDefault false;
 
   # Enable plymouth
   boot.plymouth.enable = true;
