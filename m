From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: `zramSwap` not working with `qemu-vm`
Date: Tue, 20 Sep 2022 13:47:11 +0000
Message-ID: <192080.patch.f19e245c8df2@nixpkgs.nixlore.dev>
In-Reply-To: <192080@nixpkgs.nixlore.dev>
References: <192080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192080/commits/f19e245c8df21059d3343faf448bdf41218c2ca8
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/zram.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index cc2ca6314433..7aeeb423ee43 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -197,7 +197,12 @@ in
             device = "/dev/${dev}";
             priority = cfg.priority;
           };
-      in map useZramSwap devices;
+
+        # Override VMOverrides by using a priority one higher
+        mkVMOverrideOverride = mkOverride 9;
+        swapDevices = map useZramSwap devices;
+        # Detect if we're in a NixOS QEMU VM by seeing if the virtualisation.diskImage option exists
+      in if (config.virtualisation ? diskImage) then mkVMOverrideOverride swapDevices else swapDevices;
 
   };
 
