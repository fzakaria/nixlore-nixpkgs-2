From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/gnome: be pipewire by default
Date: Sun, 06 Mar 2022 22:54:13 +0000
Message-ID: <163075.patch.37112c799d3b@nixpkgs.nixlore.dev>
In-Reply-To: <163075@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075/commits/37112c799d3ba20e232745f6c568e84afd3b9cd1
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without that, gnome enables both pipewire and pulseaudio by default;
which leads to issues with eg. bluetooth headsets as the gnome settings
command go to pulseaudio but the headset is connected to pipewire (and
correctly has sound but thus can't be reconfigured)
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index e2323785149a..e8bb89661ab4 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -351,7 +351,6 @@ in
 
     (mkIf serviceCfg.core-os-services.enable {
       hardware.bluetooth.enable = mkDefault true;
-      hardware.pulseaudio.enable = mkDefault true;
       programs.dconf.enable = true;
       security.polkit.enable = true;
       services.accounts-daemon.enable = true;
@@ -367,6 +366,9 @@ in
       services.gnome.tracker.enable = mkDefault true;
       services.hardware.bolt.enable = mkDefault true;
       services.packagekit.enable = mkDefault true;
+      services.pipewire.enable = mkDefault true;
+      services.pipewire.pulse.enable = mkDefault true;
+      services.pipewire.alsa.enable = mkDefault true;
       services.udisks2.enable = true;
       services.upower.enable = config.powerManagement.enable;
       services.xserver.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
