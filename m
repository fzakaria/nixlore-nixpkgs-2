From: "hisakiyo" <34187647+hisakiyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update hyperv-guest.nix
Date: Sat, 03 Oct 2020 19:32:13 +0000
Message-ID: <99502.patch.0a12071a43fc@nixpkgs.nixlore.dev>
In-Reply-To: <99502@nixpkgs.nixlore.dev>
References: <99502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99502/commits/0a12071a43fc7e60e706f9265a889f9fd4a4d739
X-GitHub-Login: t9NVYj68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/issues/57290
---
 nixos/modules/virtualisation/hyperv-guest.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
index adc2810a9939..dbd9d10a3dd8 100644
--- a/nixos/modules/virtualisation/hyperv-guest.nix
+++ b/nixos/modules/virtualisation/hyperv-guest.nix
@@ -52,6 +52,11 @@ in {
         SUBSYSTEM=="cpu", ACTION=="add", DEVPATH=="/devices/system/cpu/cpu[0-9]*", TEST=="online", ATTR{online}="1"
       '';
     });
+    
+    services.xserver = { 
+      modules = [ pkgs.xorg.xf86videofbdev ]; 
+      videoDrivers = [ "hyperv_fb" ]; 
+    };
 
     systemd = {
       packages = [ config.boot.kernelPackages.hyperv-daemons.lib ];
