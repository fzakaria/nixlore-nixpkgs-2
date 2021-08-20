From: "Your Name" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] NixOS AWS AMI: Create boot entries for each system generation
Date: Fri, 20 Aug 2021 18:03:02 +0000
Message-ID: <134981.patch.c042c1a1f8bf@nixpkgs.nixlore.dev>
In-Reply-To: <134981@nixpkgs.nixlore.dev>
References: <134981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134981/commits/c042c1a1f8bf2e8970a2ca038109fd23eaeb341c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/amazon-image.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 7ee5c096af98..bf5c04543a70 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -140,10 +140,6 @@ in
         copy_bin_and_libs ${pkgs.util-linux}/sbin/swapon
       '';
 
-    # Don't put old configurations in the GRUB menu.  The user has no
-    # way to select them anyway.
-    boot.loader.grub.configurationLimit = 0;
-
     # Allow root logins only using the SSH key that the user specified
     # at instance creation time.
     services.openssh.enable = true;
