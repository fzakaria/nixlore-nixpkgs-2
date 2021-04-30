From: "Kanashimia" <kanashimia@kanashi.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: fix autostart
Date: Fri, 30 Apr 2021 05:28:05 +0000
Message-ID: <121238.patch.24d63b804774@nixpkgs.nixlore.dev>
In-Reply-To: <121238@nixpkgs.nixlore.dev>
References: <121238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121238/commits/24d63b80477461bc5f92a9b13cced6dfce1e6bbc
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/ibus.nix | 27 ++++--------------------
 1 file changed, 4 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index 1aaa5a952bea..af0efab2a001 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -9,22 +9,6 @@ let
     name  = "ibus-engine";
     check = x: (lib.types.package.check x) && (attrByPath ["meta" "isIbusEngine"] false x);
   };
-
-  impanel =
-    if cfg.panel != null
-    then "--panel=${cfg.panel}"
-    else "";
-
-  ibusAutostart = pkgs.writeTextFile {
-    name = "autostart-ibus-daemon";
-    destination = "/etc/xdg/autostart/ibus-daemon.desktop";
-    text = ''
-      [Desktop Entry]
-      Name=IBus
-      Type=Application
-      Exec=${ibusPackage}/bin/ibus-daemon --daemonize --xim ${impanel}
-    '';
-  };
 in
 {
   imports = [
@@ -57,18 +41,15 @@ in
   config = mkIf (config.i18n.inputMethod.enabled == "ibus") {
     i18n.inputMethod.package = ibusPackage;
 
-    environment.systemPackages = [
-      ibusAutostart
-    ];
-
     # Without dconf enabled it is impossible to use IBus
     programs.dconf.enable = true;
 
     programs.dconf.packages = [ ibusPackage ];
 
-    services.dbus.packages = [
-      ibusAutostart
-    ];
+    services.xserver.displayManager.sessionCommands = ''
+      ${ibusPackage}/bin/ibus-daemon -dx \
+        ${optionalString (cfg.panel != null) "--panel ${cfg.panel}"}
+    '';
 
     environment.variables = {
       GTK_IM_MODULE = "ibus";
