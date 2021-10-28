From: "Justin Sleep" <justin@midnightmechanism.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: build in Cherryview pinctrl driver
Date: Thu, 28 Oct 2021 00:17:44 +0000
Message-ID: <143252.patch.64ae39682976@nixpkgs.nixlore.dev>
In-Reply-To: <143252@nixpkgs.nixlore.dev>
References: <143252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143252/commits/64ae39682976c0d3816a5678a7a7a08591ec4292
X-GitHub-Login: justin-sleep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows integrated keyboards on Braswell and Cherryview devices to function properly.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0e48b2460bc8..f591910f560b 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -802,6 +802,9 @@ let
       NET_FC             = yes; # Fibre Channel driver support
       # GPIO on Intel Bay Trail, for some Chromebook internal eMMC disks
       PINCTRL_BAYTRAIL   = yes;
+      # GPIO for Braswell and Cherryview devices
+      # Needs to be built-in to for integrated keyboards to function properly
+      PINCTRL_CHERRYVIEW = yes;
       # 8 is default. Modern gpt tables on eMMC may go far beyond 8.
       MMC_BLOCK_MINORS   = freeform "32";
 
