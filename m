From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kernel: only enable PINCTRL_AMD on 5.19+
Date: Wed, 10 Aug 2022 11:33:36 +0000
Message-ID: <185890.patch.d0f1798d9b62@nixpkgs.nixlore.dev>
In-Reply-To: <185890@nixpkgs.nixlore.dev>
References: <185890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185890/commits/d0f1798d9b62e91135fbabdddf558e77b6c6e07f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e901eeae0da1f2a4342e9773021e8131d54319f)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 26edac0cae5d..e1d4cdb83648 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -847,7 +847,7 @@ let
       MTRR_SANITIZER     = yes;
       NET_FC             = yes; # Fibre Channel driver support
       # Needed for touchpads to work on some AMD laptops
-      PINCTRL_AMD        = yes;
+      PINCTRL_AMD        = whenAtLeast "5.19" yes;
       # GPIO on Intel Bay Trail, for some Chromebook internal eMMC disks
       PINCTRL_BAYTRAIL   = yes;
       # GPIO for Braswell and Cherryview devices
