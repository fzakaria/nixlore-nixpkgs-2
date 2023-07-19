From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/nix-channel: Apply suggestions from code review
Date: Wed, 19 Jul 2023 14:03:04 +0000
Message-ID: <244354.patch.f9ab74d05f55@nixpkgs.nixlore.dev>
In-Reply-To: <244354@nixpkgs.nixlore.dev>
References: <244354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244354/commits/f9ab74d05f5544691d26f7a2bf51212f75b874d3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit a1d0ee8c505472625e1c48a73843447269878bf0)
---
 nixos/modules/config/nix-channel.nix |  2 +-
 nixos/tests/installer.nix            | 13 +++++--------
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 1fff2211b2f9..5eb6e6883968 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -85,7 +85,7 @@ in
         fi
       '';
 
-    environment.extraSetup = mkIf (! cfg.channel.enable) ''
+    environment.extraSetup = mkIf (!cfg.channel.enable) ''
       rm $out/bin/nix-channel
     '';
 
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index bb9e30066b11..dac6906762a4 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -300,13 +300,11 @@ let
           rm /etc/nixos/configuration.nix
         """)
         machine.copy_from_host_via_shell(
-          "${ makeConfig {
-                inherit bootLoader grubDevice grubIdentifier
-                        grubUseEfi extraConfig;
-                forceGrubReinstallCount = 1;
-                flake = true;
-              }
-          }",
+          "${makeConfig {
+               inherit bootLoader grubDevice grubIdentifier grubUseEfi extraConfig;
+               forceGrubReinstallCount = 1;
+               flake = true;
+            }}",
           "/root/my-config/configuration.nix",
         )
         machine.copy_from_host_via_shell(
@@ -366,7 +364,6 @@ let
 
       ${postBootCommands}
       machine.shutdown()
-
     '';
 
 
