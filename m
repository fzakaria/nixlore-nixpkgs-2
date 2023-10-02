From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Mon, 02 Oct 2023 00:59:55 +0000
Message-ID: <258502.patch.921c9b972518@nixpkgs.nixlore.dev>
In-Reply-To: <258502@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502/commits/921c9b972518fef9dfc6f0254f850bb51681d94a
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/qemu-common.nix          |  1 +
 pkgs/top-level/darwin-packages.nix | 15 ++++++++-------
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
index 4fff2e0a6f15..ba0782d9fa46 100644
--- a/nixos/lib/qemu-common.nix
+++ b/nixos/lib/qemu-common.nix
@@ -40,6 +40,7 @@ rec {
       otherHostGuestMatrix = {
         aarch64-darwin = {
           aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt,gic-version=2,accel=hvf:tcg -cpu max";
+          x86_64-linux = "${qemuPkg}/bin/qemu-system-x86_64 -machine type=q35,accel=hvf:tcg -cpu max";
         };
         x86_64-darwin = {
           x86_64-linux = "${qemuPkg}/bin/qemu-system-x86_64 -machine type=q35,accel=hvf:tcg -cpu max";
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index ed049340332c..97347593580c 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -223,24 +223,25 @@ impure-cmds // appleSourcePackages // chooseLibs // {
   discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };
 
   # See doc/builders/special/darwin-builder.section.md
-  linux-builder = lib.makeOverridable ({ modules }:
+  linux-builder = lib.makeOverridable ({ modules, guestSystem }:
     let
-      toGuest = builtins.replaceStrings [ "darwin" ] [ "linux" ];
-
       nixos = import ../../nixos {
         configuration = {
           imports = [
             ../../nixos/modules/profiles/macos-builder.nix
           ] ++ modules;
 
-          virtualisation.host = { inherit pkgs; };
+          # Default to the same pkgs as the host system, but allow overriding.
+          virtualisation.host.pkgs = lib.mkOverride 900 pkgs;
         };
 
-        system = toGuest stdenv.hostPlatform.system;
+        system = guestSystem;
       };
-
     in
-      nixos.config.system.build.macos-builder-installer) { modules = [ ]; };
+      nixos.config.system.build.macos-builder-installer) {
+        modules = [ ];
+        guestSystem = builtins.replaceStrings [ "darwin" ] [ "linux" ] stdenv.hostPlatform.system;
+      };
 
 } // lib.optionalAttrs config.allowAliases {
   builder = throw "'darwin.builder' has been changed and renamed to 'darwin.linux-builder'. The default ssh port is now 31022. Please update your configuration or override the port back to 22. See https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder"; # added 2023-07-06
