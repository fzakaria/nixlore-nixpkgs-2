From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] nixos/matrix-corporal: Create module
Date: Fri, 24 Jul 2020 16:25:49 +0000
Message-ID: <93777.patch.2e3af12f87dc@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/2e3af12f87dcc634733ebed5ca85f66a2d925aa5
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/matrix-corporal.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 nixos/modules/services/misc/matrix-corporal.nix

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
new file mode 100644
index 000000000000..1d42a111ca26
--- /dev/null
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -0,0 +1,33 @@
+{ lib, pkgs, config, ... }:
+let
+  cfg = config.services.matrix-corporal;
+in
+{
+  options.services.matrix-corporal = {
+    enable = lib.mkEnableOption "Enable matrix-corporal";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.matrix-corporal;
+    };
+
+    settings = lib.mkOption {
+      default = {};
+      description = ''
+        Configuration for matrix-corporal, see <link xlink:href="https://github.com/devture/matrix-corporal/blob/master/docs/configuration.md"/>
+        for supported values.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.matrix-corporal = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        DynamicUser="yes";
+        ExecStart = "${cfg.package}/bin/matrix-corporal -c ${pkgs.writeTextFile {name = "matrix-corporal-config.json"; text = lib.generators.toJSON {} cfg.settings;}}";
+      };
+    };
+  };
+}
