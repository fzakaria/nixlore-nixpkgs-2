From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] [fixup] actually fix definition
Date: Sun, 13 Dec 2020 19:43:05 +0000
Message-ID: <106846.patch.2e9eb9442d55@nixpkgs.nixlore.dev>
In-Reply-To: <106846@nixpkgs.nixlore.dev>
References: <106846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106846/commits/2e9eb9442d5542ec6e1e6be9375b50a30823f90c
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index c8b6ccf678cc..04dc451c9ef0 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -89,10 +89,7 @@ let
 
       isModular = config.isYes "MODULES";
 
-      # If the kernel config option for building DTBs is set, that
-      # takes priority. Otherwise, check if DTBs are usually enabled
-      # on the platform we're building for.
-      buildDTBs = if config.isSet "DTB" then config.isYes "DTB" else stdenv.hostPlatform.linux-kernel.DTB or false;
+      buildDTBs = kernelConf.DTB or false;
 
       installsFirmware = (config.isEnabled "FW_LOADER") &&
         (isModular || (config.isDisabled "FIRMWARE_IN_KERNEL")) &&
