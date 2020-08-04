From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] borgbackup: Add assertion for backupCommand
Date: Tue, 04 Aug 2020 22:15:37 +0000
Message-ID: <94685.patch.617717839282@nixpkgs.nixlore.dev>
In-Reply-To: <94685@nixpkgs.nixlore.dev>
References: <94685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94685/commits/61771783928200b51feee42bb9c5796434fe1f96
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index ca1c920d6e0e..04c2d20754d5 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -182,6 +182,13 @@ let
       + " without at least one public key";
   };
 
+  mkCommandAssertions = name: cfg: {
+    assertion = (cfg.backupCommand != null) -> (cfg.paths == [ "-" ]);
+    message = ''
+      borgbackup.jobs.${name}.paths must be set to [ "-" ] while specifying a backupCommand!
+    '';
+  };
+
   mkRemovableDeviceAssertions = name: cfg: {
     assertion = !(isLocalPath cfg.repo) -> !cfg.removableDevice;
     message = ''
@@ -671,6 +678,7 @@ in {
       assertions =
         mapAttrsToList mkPassAssertion jobs
         ++ mapAttrsToList mkKeysAssertion repos
+        ++ mapAttrsToList mkCommandAssertions jobs
         ++ mapAttrsToList mkRemovableDeviceAssertions jobs;
 
       system.activationScripts = mapAttrs' mkActivationScript jobs;
