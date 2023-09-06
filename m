From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iso-image: disable graphical GRUB on GNOME ISOs too
Date: Wed, 06 Sep 2023 10:38:14 +0000
Message-ID: <253608.patch.f387b065b1f7@nixpkgs.nixlore.dev>
In-Reply-To: <253608@nixpkgs.nixlore.dev>
References: <253608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253608/commits/f387b065b1f7d68135b91bfb431a2f9db9cd9611
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's broken for a lot of people.
---
 .../modules/installer/cd-dvd/installation-cd-graphical-gnome.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
index ea8056ff870c..573b31b439c2 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
@@ -6,7 +6,6 @@
   imports = [ ./installation-cd-graphical-base.nix ];
 
   isoImage.edition = "gnome";
-  isoImage.graphicalGrub = true;
 
   services.xserver.desktopManager.gnome = {
     # Add Firefox and other tools useful for installation to the launcher
