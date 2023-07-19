From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/nix-channel: Take care of NIX_PATH's non-empty default when disabled
Date: Wed, 19 Jul 2023 14:03:03 +0000
Message-ID: <244354.patch.9f7aa1d07a53@nixpkgs.nixlore.dev>
In-Reply-To: <244354@nixpkgs.nixlore.dev>
References: <244354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244354/commits/9f7aa1d07a53ed5d11d03a7acc0c824c8024051e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61afc4d1662fe426f02b28e386f2e053f887b6d6)
---
 nixos/modules/config/nix-channel.nix |  7 ++++++-
 nixos/tests/installer.nix            | 12 ++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index a18157360cab..1fff2211b2f9 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -9,6 +9,7 @@
 { config, lib, ... }:
 let
   inherit (lib)
+    mkDefault
     mkIf
     mkOption
     stringAfter
@@ -88,10 +89,14 @@ in
       rm $out/bin/nix-channel
     '';
 
-    environment.sessionVariables = mkIf (cfg.nixPath != []) {
+    # NIX_PATH has a non-empty default according to Nix docs, so we don't unset
+    # it when empty.
+    environment.sessionVariables = {
       NIX_PATH = cfg.nixPath;
     };
 
+    nix.settings.nix-path = mkIf (! cfg.channel.enable) (mkDefault "");
+
     system.activationScripts.nix-channel = mkIf cfg.channel.enable
       (stringAfter [ "etc" "users" ] ''
         # Subscribe the root user to the NixOS channel by default.
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 9c2a3e173d18..bb9e30066b11 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -338,6 +338,18 @@ let
       with subtest("nix-channel command is not available anymore"):
         machine.succeed("! which nix-channel")
 
+      # Note that the channel profile is still present on disk, but configured
+      # not to be used.
+      with subtest("builtins.nixPath is now empty"):
+        machine.succeed("""
+          [[ "[ ]" == "$(nix-instantiate builtins.nixPath --eval --expr)" ]]
+        """)
+
+      with subtest("<nixpkgs> does not resolve"):
+        machine.succeed("""
+          ! nix-instantiate '<nixpkgs>' --eval --expr
+        """)
+
       with subtest("Evaluate flake config in fresh env without nix-channel"):
         machine.succeed("nixos-rebuild switch --flake /root/my-config#xyz")
 
