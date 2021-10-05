From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/79] nixos/containers-next: make sure that the module works fine with `restrictedEval` being active
Date: Tue, 05 Oct 2021 19:46:37 +0000
Message-ID: <140669.patch.a5db036e7122@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/a5db036e7122635e9ee4215b0cc2873483d5695e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to get it running on my Hydra.
---
 jobset.nix                                       | 2 ++
 nixos/modules/virtualisation/containers-next.nix | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/jobset.nix b/jobset.nix
index cd3fe9e4ddf2..e9c05cc330d8 100644
--- a/jobset.nix
+++ b/jobset.nix
@@ -1,6 +1,8 @@
+{ nixpkgs }:
 let
   release = import ./nixos/release.nix {
     supportedSystems = [ "x86_64-linux" ];
+    inherit nixpkgs;
   };
 in
 
diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index f9c4fb231682..fb4705dfc686 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -139,7 +139,7 @@ let
       };
 
   mkImage = name: config:
-    { container = import "${config.nixpkgs}/nixos/lib/eval-config.nix" {
+    { container = import "${toString config.nixpkgs}/nixos/lib/eval-config.nix" {
         system = pkgs.system;
         modules = [
           ({ pkgs, ... }: {
@@ -284,7 +284,7 @@ in {
           };
 
           nixpkgs = mkOption {
-            default = pkgs.path;
+            default = ../../..;
             type = types.path;
             description = ''
               Path to the `nixpkgs`-checkout or channel to use for the container.
