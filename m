From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Sat, 30 Jul 2022 06:52:42 +0000
Message-ID: <173661.rc933763120@nixpkgs.nixlore.dev>
In-Reply-To: <173661.rc922580015@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev> <173661.rc922580015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#discussion_r933763120
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -10,7 +10,17 @@ with lib;
> [...]
> +
> +  documentation.man.enable = mkDefault false;
> +
>    documentation.nixos.enable = mkDefault false;
>  
>    programs.command-not-found.enable = mkDefault false;
> +
> +  services.logrotate.enable = mkDefault false;

Or this variant:
```diff
diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index d3a2e0ed151..b6b4dcff1d0 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -55,6 +55,8 @@ in
     ../profiles/clone-config.nix
   ];

+  environment.noXlibs = lib.mkOverride 500 false;
+
   options = {
     virtualisation.lxc = {
       templates = mkOption {

```
