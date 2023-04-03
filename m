From: "Geraint Ballinger" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/darwin-builder: add additional options
Date: Mon, 03 Apr 2023 14:05:47 +0000
Message-ID: <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
In-Reply-To: <224480@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480/commits/6015c83f1ec4b143d1500fde0172be381f754d8a
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../special/darwin-builder.section.md         | 31 ++++++++++----
 nixos/modules/profiles/macos-builder.nix      | 41 +++++++++++++++----
 2 files changed, 57 insertions(+), 15 deletions(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index f0b9ca5daff1..30bf2d095102 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -67,10 +67,9 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
 ```
 {
   inputs = {
-    nixpkgs.url = "path:/Users/geraint.ballinger/Documents/personal/nixpkgs";
-    nixpkgs-unstable.url = github:NixOS/nixpkgs/nixpkgs-unstable;
+    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-22.11-darwin";
     darwin.url = "github:lnl7/nix-darwin/master";
-    darwin.inputs.nixpkgs.follows = "nixpkgs-unstable";
+    darwin.inputs.nixpkgs.follows = "nixpkgs";
   };
 
   outputs = { self, darwin, nixpkgs, ... }@inputs:
@@ -81,7 +80,7 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
     pkgs = nixpkgs.legacyPackages."${system}";
     linuxSystem = builtins.replaceStrings [ "darwin" ] [ "linux" ] system;
 
-    darwin-builder = nixpkgs.nixosSystem {
+    darwin-builder = nixpkgs.lib.nixosSystem {
       system = linuxSystem;
       modules = [
         "${nixpkgs}/nixos/modules/profiles/macos-builder.nix"
@@ -105,7 +104,6 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
 
             launchd.daemons.darwin-builder = {
               command = "${darwin-builder.config.system.build.macos-builder-installer}/bin/create-builder";
-              path = [ "/usr/bin" pkgs.coreutils pkgs.nix ];
               serviceConfig = {
                 KeepAlive = true;
                 RunAtLoad = true;
@@ -127,6 +125,25 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
 Initially you should not change the builder configuration else you will not be
 able to use the binary cache. However, after you have the builder running locally
 you may use it to build a modified builder with additional storage or memory.
-To do this, import the `macos-builder` module into your nix configuration and
-edit the `virtualisation.darwin-builder.*` parameters as desired and rebuild.
+
+To do this, you just need to set the `virtualisation.darwin-builder.*` parameters as
+in the example below and rebuild.
+
+```
+    darwin-builder = nixpkgs.lib.nixosSystem {
+      system = linuxSystem;
+      modules = [
+        "${nixpkgs}/nixos/modules/profiles/macos-builder.nix"
+        {
+          virtualisation.host.pkgs = pkgs;
+          virtualisation.darwin-builder.diskSize = 5120;
+          virtualisation.darwin-builder.memorySize = 1024;
+          virtualisation.darwin-builder.hostPort = 33022;
+          virtualisation.darwin-builder.workingDirectory = "/var/lib/darwin-builder";
+        }
+      ];
+```
+
+You may make any other changes to your VM in this attribute set. For example,
+you could enable Docker or X11 forwarding to your Darwin host.
 
diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index eedfa048732b..768c673e7f37 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -7,6 +7,8 @@ let
 
   keyType = "ed25519";
 
+  cfg = config.virtualisation.darwin-builder;
+
 in
 
 {
@@ -55,6 +57,23 @@ in
         stop garbage collection on the runner
       '';
     };
+    workingDirectory = mkOption {
+       default = ".";
+       type = types.str;
+       example = "/var/lib/darwin-builder";
+       description = ''
+         The working directory to use to run the script. When running
+         as part of a flake will need to be set to a non read-only filesystem.
+       '';
+    };
+    hostPort = mkOption {
+      default = 22;
+      type = types.int;
+      example = 31022;
+      description = ''
+        The localhost host port to forward TCP to the guest port.
+      '';
+    };
   };
 
   config = {
@@ -86,9 +105,9 @@ in
     nix.settings = {
       auto-optimise-store = true;
 
-      min-free = config.virtualisation.darwin-builder.min-free;
+      min-free = cfg.min-free;
 
-      max-free = config.virtualisation.darwin-builder.max-free;
+      max-free = cfg.max-free;
 
       trusted-users = [ "root" user ];
     };
@@ -120,7 +139,13 @@ in
 
         hostPkgs = config.virtualisation.host.pkgs;
 
-        script = hostPkgs.writeShellScriptBin "create-builder" ''
+  script = hostPkgs.writeShellScriptBin "create-builder" (
+          # When running as non-interactively as part of a DarwinConfiguration the working directory
+          # must be set to a writeable directory.
+        (if cfg.workingDirectory != "." then ''
+          ${hostPkgs.coreutils}/bin/mkdir --parent "${cfg.workingDirectory}"
+          cd "${cfg.workingDirectory}"
+  '' else "") + ''
           KEYS="''${KEYS:-./keys}"
           ${hostPkgs.coreutils}/bin/mkdir --parent "''${KEYS}"
           PRIVATE_KEY="''${KEYS}/${user}_${keyType}"
@@ -132,8 +157,8 @@ in
           if ! ${hostPkgs.diffutils}/bin/cmp "''${PUBLIC_KEY}" ${publicKey}; then
             (set -x; sudo --reset-timestamp ${installCredentials} "''${KEYS}")
           fi
-          KEYS="$(nix-store --add "$KEYS")" ${config.system.build.vm}/bin/run-nixos-vm
-        '';
+          KEYS="$(${hostPkgs.nix}/bin/nix-store --add "$KEYS")" ${config.system.build.vm}/bin/run-nixos-vm
+        '');
 
       in
       script.overrideAttrs (old: {
@@ -173,12 +198,12 @@ in
     '';
 
     virtualisation = {
-      diskSize = config.virtualisation.darwin-builder.diskSize;
+      diskSize = cfg.diskSize;
 
-      memorySize = config.virtualisation.darwin-builder.memorySize;
+      memorySize = cfg.memorySize;
 
       forwardPorts = [
-        { from = "host"; guest.port = 22; host.port = 22; }
+        { from = "host"; guest.port = 22; host.port = cfg.hostPort; }
       ];
 
       # Disable graphics for the builder since users will likely want to run it
