From: "Kyle Kneitinger" <kyle@kneit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fprintd: option to inhibit PAM rule creation
Date: Mon, 21 Dec 2020 12:45:03 +0000
Message-ID: <107320.patch.2009432a847a@nixpkgs.nixlore.dev>
In-Reply-To: <107320@nixpkgs.nixlore.dev>
References: <107320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107320/commits/2009432a847ac990a8bc86b2b11db6c034ed925c
X-GitHub-Login: kneitinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `security.pam.services.<name>.fprintAuth`'s default value
is the value of `services.fprintd.enable`. Since many fingerprint
readers are located on laptops in such a way that they may be
inaccessible when the laptop lid is closed, it is tedious to undo this
default for commonly used services such as `sudo`, while keeping
occasional services like login or screen lockers. This commit adds the
`services.fprintd.global` (default: `true`), that prevents fprintd
PAM rules from being created for every service.  By having a default
value of `true`, every user's current configs will behave identically
to before if they choose to not set this option.
---
 nixos/modules/security/pam.nix              |  2 +-
 nixos/modules/services/security/fprintd.nix | 32 +++++++++------------
 2 files changed, 15 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a428103eaa96..fb3e21c30e5d 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -125,7 +125,7 @@ let
       };
 
       fprintAuth = mkOption {
-        default = config.services.fprintd.enable;
+        default = config.services.fprintd.enable && config.services.fprintd.global;
         type = types.bool;
         description = ''
           If set, fingerprint reader will be used (if exists and
diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index cbac4ef05b8d..9b5b3a13f209 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -3,25 +3,29 @@
 with lib;
 
 let
-
   cfg = config.services.fprintd;
-
 in
-
-
 {
-
   ###### interface
 
   options = {
-
     services.fprintd = {
-
       enable = mkOption {
         type = types.bool;
         default = false;
         description = ''
-          Whether to enable fprintd daemon and PAM module for fingerprint readers handling.
+          Whether to enable fprintd daemon and PAM module for fingerprint
+          readers handling.
+        '';
+      };
+
+      global = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to create <literal>fprintAuth</literal> PAM rules for all
+          services when <literal>services.fprintd.enable</literal> is
+          <literal>true</literal>.
         '';
       };
 
@@ -33,22 +37,14 @@ in
           fprintd package to use.
         '';
       };
-
     };
-
   };
 
 
   ###### implementation
-
   config = mkIf cfg.enable {
-
-    services.dbus.packages = [ pkgs.fprintd ];
-
-    environment.systemPackages = [ pkgs.fprintd ];
-
+    services.dbus.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
-
   };
-
 }
