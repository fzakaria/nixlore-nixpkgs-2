From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Extend module to be able to override the package
Date: Mon, 19 Jul 2021 18:38:50 +0000
Message-ID: <130652.patch.a43c04578c36@nixpkgs.nixlore.dev>
In-Reply-To: <130652@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652/commits/a43c04578c36de84c1102e238e524e861a96fdb2
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/1password-gui.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/1password-gui.nix b/nixos/modules/programs/1password-gui.nix
index 1a859f8076b4..b4645a9dabd2 100644
--- a/nixos/modules/programs/1password-gui.nix
+++ b/nixos/modules/programs/1password-gui.nix
@@ -16,11 +16,18 @@ in
           Whether to install 1password-gui with systme-authentication.
         '';
       };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs._1password-gui;
+        defaultText = literalExample "pkgs._1password-gui";
+        description = "Package providing <command>1password</command>.";
+      };
     };
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs._1password-gui ];
+    environment.systemPackages = [ cfg.package ];
 
     security = {
       pam.services.polkit-1.fprintAuth = true;
@@ -28,7 +35,7 @@ in
 
       wrappers = {
         _1password-keyring-helper = {
-          source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper-Real";
+          source = "${cfg.package.out}/share/1password/1Password-KeyringHelper-Real";
           owner = "root";
           group = "onepassword";
           setuid = true;
