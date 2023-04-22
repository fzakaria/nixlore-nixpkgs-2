From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/openvpn3: generate default configuration
Date: Sat, 22 Apr 2023 21:12:31 +0000
Message-ID: <227687.patch.22a1bea971b8@nixpkgs.nixlore.dev>
In-Reply-To: <227687@nixpkgs.nixlore.dev>
References: <227687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227687/commits/22a1bea971b8cc3b4d74821af8199b0dc165b41d
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/openvpn3.nix | 34 ++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
index df7e9ef22c10..a39deb364eae 100644
--- a/nixos/modules/programs/openvpn3.nix
+++ b/nixos/modules/programs/openvpn3.nix
@@ -7,7 +7,14 @@ let
 in
 {
   options.programs.openvpn3 = {
-    enable = mkEnableOption (lib.mdDoc "the openvpn3 client");
+    enable = mkEnableOption (mdDoc "the openvpn3 client");
+
+    package = mkOption {
+      default = pkgs.openvpn3;
+      defaultText = literalExpression "pkgs.openvpn3";
+      type = types.package;
+      description = mdDoc "The openvpn3 package.";
+    };
   };
 
   config = mkIf cfg.enable {
@@ -25,6 +32,31 @@ in
       gid = config.ids.gids.openvpn;
     };
 
+    systemd.tmpfiles.rules = [
+      "d /var/lib/openvpn3 0750 openvpn openvpn - -"
+    ];
+
+    systemd.services.openvpn3-netcfg-setup = {
+      description = "Generate openvpn3 configuration";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig.Type = "oneshot";
+      script = ''
+        ${cfg.package}/bin/openvpn3-admin init-config --write-configs
+        ${if config.services.resolved.enable
+        then ''
+          ${cfg.package}/bin/openvpn3-admin netcfg-service --config-unset resolv-conf
+          ${cfg.package}/bin/openvpn3-admin netcfg-service --config-set systemd-resolved yes
+        ''
+        else ''
+          ${cfg.package}/bin/openvpn3-admin netcfg-service --config-unset systemd-resolved
+          ${cfg.package}/bin/openvpn3-admin netcfg-service --config-set resolv-conf /etc/resolv.conf
+        ''}
+        service="$(busctl status net.openvpn.v3.netcfg | grep Unit=dbus | cut -d= -f2)"
+        systemctl restart "$service"
+      '';
+    };
+
     environment.systemPackages = with pkgs; [
       openvpn3
     ];
