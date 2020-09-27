From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] physlock: expose option to mute kernel messages when locked
Date: Sun, 27 Sep 2020 04:19:41 +0000
Message-ID: <98914.patch.99ac02fe206d@nixpkgs.nixlore.dev>
In-Reply-To: <98914@nixpkgs.nixlore.dev>
References: <98914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98914/commits/99ac02fe206ddca11acd4e65d2c6c1fe2f838771
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/physlock.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/physlock.nix b/nixos/modules/services/security/physlock.nix
index da5c22a90a09..7695817b8c03 100644
--- a/nixos/modules/services/security/physlock.nix
+++ b/nixos/modules/services/security/physlock.nix
@@ -10,6 +10,8 @@ in
 
   ###### interface
 
+  meta.maintainers = with lib.maintainers; [ ghuntley ];
+
   options = {
 
     services.physlock = {
@@ -94,6 +96,14 @@ in
 
       };
 
+      muteKernelMessages = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to mute kernel messages on console while physlock is running.
+        '';
+      };
+
     };
 
   };
@@ -119,7 +129,7 @@ in
                 ++ cfg.lockOn.extraTargets;
         serviceConfig = {
           Type = "forking";
-          ExecStart = "${pkgs.physlock}/bin/physlock -d${optionalString cfg.disableSysRq "s"}${optionalString (cfg.lockMessage != "") " -p \"${cfg.lockMessage}\""}";
+          ExecStart = "${pkgs.physlock}/bin/physlock -d${optionalString cfg.disableSysRq "s"}${optionalString cfg.muteKernelMessages "m"}${optionalString (cfg.lockMessage != "") " -p \"${cfg.lockMessage}\""}";
         };
       };
 
