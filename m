From: "Geraint Ballinger" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/darwin-builder Update documentation
Date: Fri, 02 Jun 2023 11:21:38 +0000
Message-ID: <235570.patch.93e99b7a0b9c@nixpkgs.nixlore.dev>
In-Reply-To: <235570@nixpkgs.nixlore.dev>
References: <235570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235570/commits/93e99b7a0b9c7ae61af20a4e4b630e921e5c5981
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix example darwin-builder flake in docs throwing
both null and not null error on `system.nixos.revision`.
---
 doc/builders/special/darwin-builder.section.md | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index 30bf2d095102..b62894cc64cf 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -67,7 +67,7 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
 ```
 {
   inputs = {
-    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-22.11-darwin";
+    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-23.05-darwin";
     darwin.url = "github:lnl7/nix-darwin/master";
     darwin.inputs.nixpkgs.follows = "nixpkgs";
   };
@@ -77,6 +77,7 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
 
     inherit (darwin.lib) darwinSystem;
     system = "aarch64-darwin";
+    workingDirectory = "/var/lib/darwin-builder";
     pkgs = nixpkgs.legacyPackages."${system}";
     linuxSystem = builtins.replaceStrings [ "darwin" ] [ "linux" ] system;
 
@@ -84,7 +85,10 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
       system = linuxSystem;
       modules = [
         "${nixpkgs}/nixos/modules/profiles/macos-builder.nix"
-        { virtualisation.host.pkgs = pkgs; }
+        { virtualisation.host.pkgs = pkgs;
+          virtualisation.darwin-builder.workingDirectory = workingDirectory;
+          system.nixos.revision = nixpkgs.lib.mkForce null;
+        }
       ];
     };
   in {
@@ -101,7 +105,8 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
               maxJobs = 4;
               supportedFeatures = [ "kvm" "benchmark" "big-parallel" ];
             }];
-
+            # enable the nix-daemon (for multi-user installs)
+            services.nix-daemon.enable = true;
             launchd.daemons.darwin-builder = {
               command = "${darwin-builder.config.system.build.macos-builder-installer}/bin/create-builder";
               serviceConfig = {
