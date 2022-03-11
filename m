From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Export all nixos/modules/profiles from nixpkgs flake
Date: Fri, 11 Mar 2022 00:08:21 +0000
Message-ID: <163635.patch.97ac2e2f30cf@nixpkgs.nixlore.dev>
In-Reply-To: <163635@nixpkgs.nixlore.dev>
References: <163635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163635/commits/97ac2e2f30cfcb1ac1b250b6edb0dbb0cc774db2
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/flake.nix b/flake.nix
index c48d6c68e583..ee181c140e94 100644
--- a/flake.nix
+++ b/flake.nix
@@ -43,7 +43,21 @@
       legacyPackages = forAllSystems (system: import ./. { inherit system; });
 
       nixosModules = {
+        # Profiles included by nixos-generate-config
         notDetected = import ./nixos/modules/installer/scan/not-detected.nix;
+
+        # Additional profiles described in the manual
+        allHardware = import ./nixos/modules/profiles/all-hardware.nix;
+        base = import ./nixos/modules/profiles/base.nix;
+        cloneConfig = import ./nixos/modules/profiles/clone-config.nix;
+        demo = import ./nixos/modules/profiles/demo.nix;
+        dockerContainer = import ./nixos/modules/profiles/docker-container.nix;
+        graphical = import ./nixos/modules/profiles/graphical.nix;
+        hardened = import ./nixos/modules/profiles/hardened.nix;
+        headless = import ./nixos/modules/profiles/headless.nix;
+        installationDevice = import ./nixos/modules/profiles/installation-device.nix;
+        minimal = import ./nixos/modules/profiles/minimal.nix;
+        qemuGuest = import ./nixos/modules/profiles/qemu-guest.nix;
       };
     };
 }
