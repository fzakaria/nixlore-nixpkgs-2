From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] Add option failLogInCommitMsg
Date: Sun, 30 Apr 2023 09:11:39 +0000
Message-ID: <229085.patch.7b2ee11629fe@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/7b2ee11629fe40086fbce14478badd6fb97fbf02
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 19 ++++++++++++++-----
 nixos/tests/flake-auto-upgrade.nix         |  1 +
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index 565be8d4ebea..139b20beae38 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -91,12 +91,16 @@ in {
         description = "Command to update the config";
       };
 
-      postCommands = mkOption {
-        default = ''
-          oldmessage=$(${pkgs.git}/bin/git log -n1 --pretty=%B)
-          faillog=$(cat fail.log | ${pkgs.gawk}/bin/awk '{print $0 " failed"}')
-          ${pkgs.git}/bin/git commit --amend -m "$(echo $oldmessage; printf "\n\n"; echo $faillog)"
+      failLogInCommitMsg = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Wether to append a list of the failed `buildAttributes` to the commit message
         '';
+      };
+
+      postCommands = mkOption {
+        default = "";
         type = types.str;
         description = ''
           Commands to be executed after the update
@@ -206,6 +210,11 @@ in {
         rm -f ./*.log
         ${cfg.updateScript}
         ${mkBuilds cfg.buildAttributes}
+        ${lib.optionalString cfg.failLogInCommitMsg ''
+          oldmessage=$(${pkgs.git}/bin/git log -n1 --pretty=%B)
+          faillog=$(cat fail.log | ${pkgs.gawk}/bin/awk '{print $0 " failed"}')
+          ${pkgs.git}/bin/git commit --amend -m "$(echo $oldmessage; printf "\n\n"; echo $faillog)"
+        ''}
         ${cfg.postCommands}
         ${pkgs.git}/bin/git push || ${pkgs.git}/bin/git push --set-upstream origin ${cfg.updateBranch}
       '';
diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
index a39338b75221..c6fb0a811cd1 100644
--- a/nixos/tests/flake-auto-upgrade.nix
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -48,6 +48,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
           };
           updateBranch = "update";
           buildAttributes = [ "attr1" "attr2" ];
+          failLogInCommitMsg = true;
         };
         nixpkgs.overlays = [ nixOverlay ];
       };
