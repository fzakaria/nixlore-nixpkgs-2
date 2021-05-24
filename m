From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plocate: basic WIP module
Date: Mon, 24 May 2021 14:01:52 +0000
Message-ID: <124260.patch.d14a6dcbb80d@nixpkgs.nixlore.dev>
In-Reply-To: <124260@nixpkgs.nixlore.dev>
References: <124260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124260/commits/d14a6dcbb80d723b6f5949509547c4473e0760e9
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/plocate.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 nixos/modules/programs/plocate.nix

diff --git a/nixos/modules/programs/plocate.nix b/nixos/modules/programs/plocate.nix
new file mode 100644
index 000000000000..e400e0832a8b
--- /dev/null
+++ b/nixos/modules/programs/plocate.nix
@@ -0,0 +1,39 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.plocate;
+
+  inherit (lib) mkEnableOption mkIf mkOption types;
+
+in
+{
+  meta.maintainers = with lib.maintainers; [ peterhoeg ];
+
+  options.toupstream.programs.plocate = {
+    enable = mkEnableOption "plocate";
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ package ];
+
+    security.wrappers = {
+      plocate = {
+        source = "${lib.getBin package}/bin/plocate";
+        owner = "root";
+        group = "plocate";
+      };
+    };
+
+    systemd = {
+      packages = [ package ];
+
+      timers.plocate-updatedb.wantedBy = [ "timers.target" ];
+
+      tmpfiles.rules = [
+        "d /var/lib/plocate 0775 root plocate -"
+      ];
+    };
+
+    users.groups.plocate = { };
+  };
+}
