From: "Terra Brown" <superloach42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules: add "sdhci_pci" to availableKernelModules
Date: Fri, 22 Jan 2021 04:10:59 +0000
Message-ID: <110435.patch.c2a901798e85@nixpkgs.nixlore.dev>
In-Reply-To: <110435@nixpkgs.nixlore.dev>
References: <110435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110435/commits/c2a901798e85c2f5108df679fba9b9f7702fac96
X-GitHub-Login: superloach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered issues booting the live image on an Acer R11 Chromebook (CYAN). Got help from @samueldr on Freenode, and adding this module fixed it. Likely useful for other platforms/situations where booting from SD is necessary.
---
 nixos/modules/profiles/all-hardware.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index d460c52dbefd..e22c56b53c37 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -37,6 +37,9 @@ in
       # drives.
       "uas"
 
+      # SD cards.
+      "sdhci_pci"
+
       # Firewire support.  Not tested.
       "ohci1394" "sbp2"
 
