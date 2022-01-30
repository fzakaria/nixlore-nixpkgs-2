From: "Philipp Woelfel" <woelfel@ucalgary.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fail2ban: add option to enable sending mail
Date: Sun, 30 Jan 2022 07:20:01 +0000
Message-ID: <157364.patch.7fdb6f7c3746@nixpkgs.nixlore.dev>
In-Reply-To: <157364@nixpkgs.nixlore.dev>
References: <157364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157364/commits/7fdb6f7c374660cf717b5576432bc5816e95cfef
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 45 +++++++++++++++++---
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 67e1026dcef4..fc081176ada0 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -240,16 +240,41 @@ in
         '';
       };
 
+      mail = {
+        enable = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether to allow fail2ban send notification emails. Enabling this disables some sandboxing features of the fail2ban systemd service, which may reduce security. You should probably enable <option>services.postfix</option> or some other MTA for this to work. To send whois-lines (e.g., with <literal>action_mwl</literal>), add <literal>pkgs.whois</literal> to <option>fail2ban.extraPackages</option>.
+          '';
+        };
+
+        destemail = mkOption {
+          default = "";
+          type = types.str;
+          description = ''
+            E-mail address to which notification mails are sent.
+          '';
+        };
+
+        sender = mkOption {
+          default = "";
+          type = types.str;
+          description = ''
+            Sender address for notification mails.
+          '';
+        };
+      };
     };
-
   };
 
   ###### implementation
 
   config = mkIf cfg.enable {
-
-    warnings = mkIf (config.networking.firewall.enable == false && config.networking.nftables.enable == false) [
+    warnings = optionals (config.networking.firewall.enable == false && config.networking.nftables.enable == false) [
       "fail2ban can not be used without a firewall"
+    ] ++ optionals (cfg.mail.enable && cfg.mail.destemail == "") [
+      "fail2ban.mail is enabled but fail2ban.mail.destemail is not set"
     ];
 
     environment.systemPackages = [ cfg.package ];
@@ -274,7 +299,9 @@ in
 
       restartTriggers = [ fail2banConf jailConf pathsConf ];
 
-      path = [ cfg.package cfg.packageFirewall pkgs.iproute2 ] ++ cfg.extraPackages;
+      path = [ cfg.package cfg.packageFirewall pkgs.iproute2 ]
+        ++ cfg.extraPackages
+        ++ optionals cfg.mail.enable [ pkgs.mailutils ];
 
       unitConfig.Documentation = "man:fail2ban(1)";
 
@@ -288,7 +315,7 @@ in
         # Capabilities
         CapabilityBoundingSet = [ "CAP_AUDIT_READ" "CAP_DAC_READ_SEARCH" "CAP_NET_ADMIN" "CAP_NET_RAW" ];
         # Security
-        NoNewPrivileges = true;
+        NoNewPrivileges = mkIf (!cfg.mail.enable) true;
         # Directory
         RuntimeDirectory = "fail2ban";
         RuntimeDirectoryMode = "0750";
@@ -297,7 +324,7 @@ in
         LogsDirectory = "fail2ban";
         LogsDirectoryMode = "0750";
         # Sandboxing
-        ProtectSystem = "strict";
+        ProtectSystem = mkIf (!cfg.mail.enable) "strict";
         ProtectHome = true;
         PrivateTmp = true;
         PrivateDevices = true;
@@ -327,6 +354,12 @@ in
       # Actions
       banaction   = ${cfg.banaction}
       banaction_allports = ${cfg.banaction-allports}
+      ${optionalString cfg.mail.enable ''
+        # Mail
+        mta = mail
+        ${optionalString (cfg.mail.destemail != "") "destemail = ${cfg.mail.destemail}"}
+        ${optionalString (cfg.mail.sender != "") "sender = ${cfg.mail.sender}"}
+      ''}
     '';
     # Block SSH if there are too many failing connection attempts.
     # Benefits from verbose sshd logging to observe failed login attempts,
