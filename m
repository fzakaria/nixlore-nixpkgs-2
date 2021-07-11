From: "cidkid" <67574902+cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome: Add appstream activationScript in gnome.nix
Date: Sun, 11 Jul 2021 04:00:32 +0000
Message-ID: <129907.patch.7b19b993e391@nixpkgs.nixlore.dev>
In-Reply-To: <129907@nixpkgs.nixlore.dev>
References: <129907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129907/commits/7b19b993e3911419a64762d13e63c6939eeeb65e
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index b0859321a525..3782d3590684 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -314,8 +314,16 @@ in
       # Override GSettings schemas
       environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
 
-       # If gnome is installed, build vim for gtk3 too.
+      # If gnome is installed, build vim for gtk3 too.
       nixpkgs.config.vim.gui = "gtk3";
+      
+      # Appstream refresh so gnome picks up new or changed applications without having to restart gnome
+      system.activationScripts = {
+        appstream.text =
+        ''
+          ${pkgs.appstream}/bin/appstreamcli refresh-cache --force
+        '';
+      };
     })
 
     (mkIf flashbackEnabled {
