From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam: Fix interaction with samba
Date: Mon, 05 Oct 2020 13:18:23 +0000
Message-ID: <99624.patch.9646ae97c894@nixpkgs.nixlore.dev>
In-Reply-To: <99624@nixpkgs.nixlore.dev>
References: <99624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99624/commits/9646ae97c8945bd7d44994205b9c1a76ceee7c1e
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9544c6078e12aacaf17abc9a13e740658b17e747 / #96672 removed the samba option
`syncPasswordsByPam`.
Need to remove this option from the pam module, otherwise it will cause build errors
---
 nixos/modules/security/pam.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 489f2a916f0f..4e1bec91ff32 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -877,8 +877,6 @@ in
         "mr ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so,"}
       ${optionalString (isEnabled (cfg: cfg.pamMount))
         "mr ${pkgs.pam_mount}/lib/security/pam_mount.so,"}
-      ${optionalString config.services.samba.syncPasswordsByPam
-        "mr ${pkgs.samba}/lib/security/pam_smbpass.so,"}
       ${optionalString (isEnabled (cfg: cfg.enableGnomeKeyring))
         "mr ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so,"}
       ${optionalString (isEnabled (cfg: cfg.startSession))
