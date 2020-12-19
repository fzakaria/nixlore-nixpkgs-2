From: "Kimat Boven" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ydotool: init module
Date: Sat, 19 Dec 2020 18:03:30 +0000
Message-ID: <107210.patch.45e0256b06e6@nixpkgs.nixlore.dev>
In-Reply-To: <107210@nixpkgs.nixlore.dev>
References: <107210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107210/commits/45e0256b06e6884124c9485dd79d260e8c900643
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/ydotool.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 nixos/modules/services/desktops/ydotool.nix

diff --git a/nixos/modules/services/desktops/ydotool.nix b/nixos/modules/services/desktops/ydotool.nix
new file mode 100644
index 000000000000..d6763851022f
--- /dev/null
+++ b/nixos/modules/services/desktops/ydotool.nix
@@ -0,0 +1,27 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let cfg = config.services.ydotool;
+in {
+  meta = {
+    maintainers = with lib.maintainers; [ kimat ];
+  };
+
+  options.services.ydotool = {
+    enable = mkEnableOption "ydotool";
+  };
+
+  config = mkIf cfg.enable {
+    systemd.user.services.ydotool = {
+      description = "Ydotool daemon";
+      path = with pkgs; [ ydotool ];
+      serviceConfig = {
+        ExecStart = "${pkgs.ydotool}/bin/ydotoold";
+        Restart = "on-failure";
+      };
+      wantedBy = [ "default.target" ];
+    };
+
+    environment.systemPackages = [ pkgs.ydotool ];
+  };
+}
