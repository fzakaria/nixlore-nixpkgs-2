From: "GRBurst" <GRBurst@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] profile-sync-daemon: add option to provide package
Date: Fri, 15 Apr 2022 15:23:24 +0000
Message-ID: <168790.patch.bf7129b959e3@nixpkgs.nixlore.dev>
In-Reply-To: <168790@nixpkgs.nixlore.dev>
References: <168790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168790/commits/bf7129b959e3a16167708411ed0e19686e15fc39
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GRBurst <GRBurst@protonmail.com>
---
 .../services/desktops/profile-sync-daemon.nix    | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktops/profile-sync-daemon.nix b/nixos/modules/services/desktops/profile-sync-daemon.nix
index 6206295272fc..6bf2e0b4c3ad 100644
--- a/nixos/modules/services/desktops/profile-sync-daemon.nix
+++ b/nixos/modules/services/desktops/profile-sync-daemon.nix
@@ -13,6 +13,14 @@ in {
         Whether to enable the Profile Sync daemon.
       '';
     };
+    package = mkOption {
+      type = package;
+      default = pkgs.profile-sync-daemon;
+      example = literalExpression "pkgs.profile-sync-daemon-user";
+      description = ''
+        Profile Sync daemon package to use.
+      '';
+    };
     resyncTimer = mkOption {
       type = str;
       default = "1h";
@@ -36,15 +44,15 @@ in {
             description = "Profile Sync daemon";
             wants = [ "psd-resync.service" ];
             wantedBy = [ "default.target" ];
-            path = with pkgs; [ rsync kmod gawk nettools util-linux profile-sync-daemon ];
+            path = with pkgs; [ rsync kmod gawk nettools util-linux cfg.package ];
             unitConfig = {
               RequiresMountsFor = [ "/home/" ];
             };
             serviceConfig = {
               Type = "oneshot";
               RemainAfterExit = "yes";
-              ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon sync";
-              ExecStop = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon unsync";
+              ExecStart = "${cfg.package}/bin/profile-sync-daemon sync";
+              ExecStop = "${cfg.package}/bin/profile-sync-daemon unsync";
             };
           };
 
@@ -58,7 +66,7 @@ in {
             path = with pkgs; [ rsync kmod gawk nettools util-linux profile-sync-daemon ];
             serviceConfig = {
               Type = "oneshot";
-              ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon resync";
+              ExecStart = "${cfg.package}/bin/profile-sync-daemon resync";
             };
           };
         };
