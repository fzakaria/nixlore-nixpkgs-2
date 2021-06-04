From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] nixos/anbox: Use a systemd mount for binderfs
Date: Fri, 04 Jun 2021 02:26:11 +0000
Message-ID: <125600.patch.e23e46b72105@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600/commits/e23e46b72105a4d3f223f018b26f89ee4e36e98b
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaner than forcing a "full" filesystem mount.

Co-authored-by: Matt Votava <mvnetbiz@gmail.com>
---
 nixos/modules/virtualisation/anbox.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
index 89cdcf53deec..4d9d71f56d14 100644
--- a/nixos/modules/virtualisation/anbox.nix
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -126,6 +126,13 @@ in
       # ANDROID_BINDER_DEVICES binder,hwbinder,vndbinder
     ];
 
+    systemd.mounts = optional (!useAnboxModules) {
+      requiredBy = [ "anbox-container-manager.service" ];
+      description = "Anbox Binder File System";
+      what = "binder";
+      where = "/dev/binderfs";
+      type = "binder";
+    };
 
     virtualisation.lxc.enable = true;
     networking.bridges.anbox0.interfaces = [];
@@ -141,18 +148,6 @@ in
       "anbox0"
     ];
 
-    fileSystems = {
-      # mount -t binder none /dev/binderfs/
-      "/dev/binderfs" = {
-        device = "none";
-        fsType = "binder";
-        # `nofail` is used here since if the user enables anbox on a system
-        # without binderfs enabled in the kernel, we do not want the system to
-        # crash and burn.
-        options = [ "nofail" ];
-      };
-    };
-
     systemd.services.anbox-container-manager = let
       anboxloc = "/var/lib/anbox";
     in {
