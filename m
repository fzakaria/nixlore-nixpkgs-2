From: "digital" <git-voopaipa@dinid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iproute2: provide extraConfig option for lookup files
Date: Fri, 13 Jan 2023 16:47:33 +0000
Message-ID: <210554.patch.dd5b6215e70d@nixpkgs.nixlore.dev>
In-Reply-To: <210554@nixpkgs.nixlore.dev>
References: <210554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210554/commits/dd5b6215e70dfda5a52bd37ec1a0215c2b7d9dce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files are used by the iproute2 tools suite to translate some
numbers into words, which are easier for humans to understand. This
commit introduces nixos options to declaratively set these mappings.
Editing the files by hand on a running system is still possible, however
changes are still not preserved across activations.
---
 nixos/modules/config/iproute2.nix | 74 +++++++++++++++++++++++--------
 1 file changed, 56 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/config/iproute2.nix b/nixos/modules/config/iproute2.nix
index 8f49e7dbf7de..84256f4377ee 100644
--- a/nixos/modules/config/iproute2.nix
+++ b/nixos/modules/config/iproute2.nix
@@ -4,29 +4,67 @@ with lib;
 
 let
   cfg = config.networking.iproute2;
-in
-{
-  options.networking.iproute2 = {
-    enable = mkEnableOption (lib.mdDoc "copy IP route configuration files");
-    rttablesExtraConfig = mkOption {
-      type = types.lines;
-      default = "";
+
+  mkEntry = path: settings: {
+    name = path;
+    value = {
+      mode = "0644";
+      text = fileContents "${pkgs.iproute2}/etc/${path}"
+        + lib.optionalString (settings != { }) "\n\n\n"
+        + lib.concatStringsSep "\n"
+        (lib.mapAttrsToList (n: v: "${toString v}	${n}") settings);
+    };
+  };
+
+  mkSettingsOption = file:
+    mkOption {
+      type = types.attrsOf types.ints.u32;
+      default = { };
+      example = {
+        name = 42;
+      };
       description = lib.mdDoc ''
-        Verbatim lines to add to /etc/iproute2/rt_tables
+        Mappings to be added to /etc/iproute2/${file}.
       '';
     };
+
+in {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "networking"
+      "iproute2"
+      "rttablesExtraConfig"
+    ] ''
+      This option was removed in favour of `networking.iproute.settings.rttables`.
+    '')
+  ];
+
+  options.networking.iproute2 = {
+    enable = mkEnableOption (lib.mdDoc "copy IP route configuration files");
+    settings = {
+      bpf_pinning = mkSettingsOption "bpf_pinning";
+      ematch_map = mkSettingsOption "ematch_map";
+      group = mkSettingsOption "group";
+      nl_protos = mkSettingsOption "nl_protos";
+      rt_dsfield = mkSettingsOption "rt_dsfield";
+      rt_protos = mkSettingsOption "rt_protos";
+      rt_realms = mkSettingsOption "rt_realms";
+      rt_scopes = mkSettingsOption "rt_scopes";
+      rt_tables = mkSettingsOption "rt_tables";
+    };
   };
 
   config = mkIf cfg.enable {
-    environment.etc."iproute2/bpf_pinning" = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/bpf_pinning"; };
-    environment.etc."iproute2/ematch_map"  = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/ematch_map";  };
-    environment.etc."iproute2/group"       = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/group";       };
-    environment.etc."iproute2/nl_protos"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/nl_protos";   };
-    environment.etc."iproute2/rt_dsfield"  = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_dsfield";  };
-    environment.etc."iproute2/rt_protos"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_protos";   };
-    environment.etc."iproute2/rt_realms"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_realms";   };
-    environment.etc."iproute2/rt_scopes"   = { mode = "0644"; text = fileContents "${pkgs.iproute2}/etc/iproute2/rt_scopes";   };
-    environment.etc."iproute2/rt_tables"   = { mode = "0644"; text = (fileContents "${pkgs.iproute2}/etc/iproute2/rt_tables")
-                                                                   + (optionalString (cfg.rttablesExtraConfig != "") "\n\n${cfg.rttablesExtraConfig}"); };
+    environment.etc = builtins.listToAttrs [
+      (mkEntry "iproute2/bpf_pinning" cfg.settings.bpf_pinning)
+      (mkEntry "iproute2/ematch_map" cfg.settings.ematch_map)
+      (mkEntry "iproute2/group" cfg.settings.group)
+      (mkEntry "iproute2/nl_protos" cfg.settings.nl_protos)
+      (mkEntry "iproute2/rt_dsfield" cfg.settings.rt_dsfield)
+      (mkEntry "iproute2/rt_protos" cfg.settings.rt_protos)
+      (mkEntry "iproute2/rt_realms" cfg.settings.rt_realms)
+      (mkEntry "iproute2/rt_scopes" cfg.settings.rt_scopes)
+      (mkEntry "iproute2/rt_tables" cfg.settings.rt_tables)
+    ];
   };
 }
