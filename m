From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: manual-combined.drv
Date: Sun, 12 Feb 2023 13:19:02 +0000
Message-ID: <215924.c1427031496@nixpkgs.nixlore.dev>
In-Reply-To: <215924@nixpkgs.nixlore.dev>
References: <215924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215924#issuecomment-1427031496
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried to reproduce this with a dummy config and and your `home.nix`, on a fresh clone of home-manager. had to change your picom module because it caused home-manager assertions to fail, which suggests that your home-manager version is also a lot older than it should be. that was not sufficient to get a system build that reproduces the failure. have you upgraded home-manager too?

config used
```
{ config, lib, pkgs, ... }:

{
  imports = [ ./home-manager/nixos/default.nix ];

  fileSystems."/".device = "/dev/foo";
  boot.loader.grub.devices = [ "/dev/foo" ];

  users.users.edvin = {
    isNormalUser = true;
    createHome = true;
  };
  home-manager.users.edvin = { pkgs, ... }: {
    imports = [ ./nix-user/home.nix ];
  };
}
```
diff to your master
```diff
diff --git a/nix-user/home.nix b/nix-user/home.nix
index 4120f77..7b8c5ca 100644
--- a/nix-user/home.nix
+++ b/nix-user/home.nix
@@ -35,8 +35,8 @@
   home.packages = with pkgs; [
     # Games
     prismlauncher
-    steam
-    lutris
     amidst
     cubiomes-viewer
     minecraft
diff --git a/nix-user/picom.nix b/nix-user/picom.nix
index 37e4f91..cad00aa 100644
--- a/nix-user/picom.nix
+++ b/nix-user/picom.nix
@@ -11,7 +11,7 @@
       fadeDelta = 10;
       fadeSteps = [0.015 1.0];
 
-      experimentalBackends = true;
       backend = "glx";
       
       opacityRules = [
```
