From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] nixos/anbox: Manage mounting /dev/binderfs
Date: Fri, 04 Jun 2021 02:26:10 +0000
Message-ID: <125600.patch.de1eb54c69e5@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600/commits/de1eb54c69e574a0babe6514d91e737a293043f6
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/anbox.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
index 05a8296b8178..89cdcf53deec 100644
--- a/nixos/modules/virtualisation/anbox.nix
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -141,6 +141,18 @@ in
       "anbox0"
     ];
 
+    fileSystems = {
+      # mount -t binder none /dev/binderfs/
+      "/dev/binderfs" = {
+        device = "none";
+        fsType = "binder";
+        # `nofail` is used here since if the user enables anbox on a system
+        # without binderfs enabled in the kernel, we do not want the system to
+        # crash and burn.
+        options = [ "nofail" ];
+      };
+    };
+
     systemd.services.anbox-container-manager = let
       anboxloc = "/var/lib/anbox";
     in {
