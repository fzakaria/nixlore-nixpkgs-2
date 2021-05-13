From: "Terra Brown" <superloach42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules: add "sdhci_pci" to availableKernelModules
Date: Thu, 13 May 2021 22:05:53 +0000
Message-ID: <122905.patch.c16c148550a4@nixpkgs.nixlore.dev>
In-Reply-To: <122905@nixpkgs.nixlore.dev>
References: <122905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122905/commits/c16c148550a4d90b5b0b5a7e31e5d1ee35d770d8
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered issues booting the live image on an Acer R11 Chromebook (CYAN). Got help from @samueldr on Freenode, and adding this module fixed it. Likely useful for other platforms/situations where booting from SD is necessary.

(cherry picked from commit c2a901798e85c2f5108df679fba9b9f7702fac96)
---
 nixos/modules/profiles/all-hardware.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 19f821ae17f3..c506a99ac2e3 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -35,6 +35,9 @@
       # drives.
       "uas"
 
+      # SD cards.
+      "sdhci_pci"
+
       # Firewire support.  Not tested.
       "ohci1394" "sbp2"
 
