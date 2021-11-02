From: "Justin Sleep" <justin@midnightmechanism.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: build in Cherryview pinctrl driver
Date: Tue, 02 Nov 2021 13:55:22 +0000
Message-ID: <144245.patch.71590d4edb26@nixpkgs.nixlore.dev>
In-Reply-To: <144245@nixpkgs.nixlore.dev>
References: <144245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144245/commits/71590d4edb2675e4316b33d239036ba920f298e8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows integrated keyboards on Braswell and Cherryview devices to function properly.

(cherry picked from commit 64ae39682976c0d3816a5678a7a7a08591ec4292)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index bcaaa05d528d..e74ffb9834fe 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -795,6 +795,9 @@ let
       NET_FC             = yes; # Fibre Channel driver support
       # GPIO on Intel Bay Trail, for some Chromebook internal eMMC disks
       PINCTRL_BAYTRAIL   = yes;
+      # GPIO for Braswell and Cherryview devices
+      # Needs to be built-in to for integrated keyboards to function properly
+      PINCTRL_CHERRYVIEW = yes;
       # 8 is default. Modern gpt tables on eMMC may go far beyond 8.
       MMC_BLOCK_MINORS   = freeform "32";
 
