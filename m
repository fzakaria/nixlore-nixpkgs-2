From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: Fix pam rule for autologin
Date: Sat, 07 Nov 2020 13:10:44 +0000
Message-ID: <103080.patch.34ee4458ab7e@nixpkgs.nixlore.dev>
In-Reply-To: <103080@nixpkgs.nixlore.dev>
References: <103080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103080/commits/34ee4458ab7e16abadb17b67a958817c127d2bfa
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix                |  4 +++-
 .../display-managers/sddm/default.nix         |  3 +++
 .../sddm/sddm-gentoo-pam-fix.patch            | 20 +++++++++++++++++++
 3 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/display-managers/sddm/sddm-gentoo-pam-fix.patch

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 103cf2050123..ec242277ed65 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -6,6 +6,7 @@
 with lib;
 
 let
+
   parentConfig = config;
 
   pamOpts = { config, name, ... }: let cfg = config; in let config = parentConfig; in {
@@ -430,7 +431,8 @@ let
               ${optionalString cfg.pamMount
                 "auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
               ${optionalString cfg.enableKwallet
-                ("auth optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so" +
+                ("auth substack system-login\n"+
+                 " auth optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so" +
                  " kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5")}
               ${optionalString cfg.enableGnomeKeyring
                 "auth optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"}
diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index f43d3ca9be38..77e61fe8bb1d 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -19,6 +19,9 @@ in mkDerivation {
 
   patches = [
     ./sddm-ignore-config-mtime.patch
+    # Fix pam rule for autologin https://github.com/sddm/sddm/issues/1265
+    # Apply sed -i '/^auth/ s/include/substack/' services/sddm.pam to sources
+    ./sddm-gentoo-pam-fix.patch
   ];
 
   postPatch =
diff --git a/pkgs/applications/display-managers/sddm/sddm-gentoo-pam-fix.patch b/pkgs/applications/display-managers/sddm/sddm-gentoo-pam-fix.patch
new file mode 100644
index 000000000000..fd187ce0c4c7
--- /dev/null
+++ b/pkgs/applications/display-managers/sddm/sddm-gentoo-pam-fix.patch
@@ -0,0 +1,20 @@
+diff --color -U 1000 -r a/services/sddm.pam b/services/sddm.pam
+--- a/services/sddm.pam	2021-01-18 12:01:11.232929452 +0100
++++ b/services/sddm.pam	2021-01-18 12:01:59.941494939 +0100
+@@ -1,15 +1,15 @@
+ #%PAM-1.0
+ 
+-auth		include		system-login
++auth		substack		system-login
+ -auth		optional	pam_gnome_keyring.so
+ -auth   optional  pam_kwallet5.so
+ 
+ account		include		system-login
+ 
+ password	include		system-login
+ -password	optional	pam_gnome_keyring.so use_authtok
+ 
+ session		optional	pam_keyinit.so force revoke
+ session		include		system-login
+ -session		optional	pam_gnome_keyring.so auto_start
+ -session  optional  pam_kwallet5.so auto_start
