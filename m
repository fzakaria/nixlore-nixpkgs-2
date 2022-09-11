From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/certbot: init
Date: Sun, 11 Sep 2022 18:55:23 +0000
Message-ID: <190826.patch.1fdb07a4c331@nixpkgs.nixlore.dev>
In-Reply-To: <190826@nixpkgs.nixlore.dev>
References: <190826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190826/commits/1fdb07a4c331e14c17cb34801170241c0719ccfb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/security/certbot.nix | 69 ++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 nixos/modules/security/certbot.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 998919f2a43a..3ff410b46a97 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -253,6 +253,7 @@
   ./security/audit.nix
   ./security/auditd.nix
   ./security/ca.nix
+  ./security/certbot.nix
   ./security/chromium-suid-sandbox.nix
   ./security/dhparams.nix
   ./security/duosec.nix
diff --git a/nixos/modules/security/certbot.nix b/nixos/modules/security/certbot.nix
new file mode 100644
index 000000000000..3b1f3dc54a82
--- /dev/null
+++ b/nixos/modules/security/certbot.nix
@@ -0,0 +1,69 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.certbot;
+in {
+
+  options = {
+
+    services.certbot = {
+
+      enable = mkEnableOption "Certbot ACME client automatic certificate renewal";
+
+      acceptTerms = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Accept the CA's terms of service. The default provider is Let's Encrypt,
+          you can find their ToS at <https://letsencrypt.org/repository/>.
+        '';
+      };
+
+      package = mkOption {
+        type = types.package;
+        description = mdDoc "Certbot package to use.";
+        default = pkgs.certbot;
+        defaultText = literalExpression "pkgs.certbot";
+      };
+
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    assertions = [{
+      assertion = cfg.acceptTerms;
+      message = ''
+        You must accept the CA's terms of service before using
+        the ACME module by setting `security.acme.acceptTerms`
+        to `true`. For Let's Encrypt's ToS see https://letsencrypt.org/repository/
+      '';
+    }];
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.timers.certbot = {
+      wantedBy = [ "timers.target" ];
+      timerConfig = {
+        OnBootSec = "60m";
+        OnUnitActiveSec = "60m";
+      };
+    };
+
+    systemd.services.certbot = {
+      serviceConfig = {
+        Type = "oneshot";
+        User = "root";
+        ExecStart = "${cfg.package}/bin/certbot renew  --quiet --agree-tos";
+      };
+    };
+
+    systemd.tmpfiles.rules = ["d /etc/letsencrypt 0750 root acme"];
+
+  };
+
+}
+
