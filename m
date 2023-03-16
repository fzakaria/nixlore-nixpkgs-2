From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 04:10:48 +0000
Message-ID: <221109.rc1138093669@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1135323830@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1135323830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138093669
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-standard.nix b/nixos/lib/eval-config-standard.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    # Standard Modules: Gather standard modules that are always part of a standard
> +    #                   configuration and place them into extra arguments so that
> +    #                   a configuration can reproduce a variant of itself inside
> +    #                   the module system.
> +    standardModules = let
> +      # Extra arguments that are useful for constructing a similar configuration.
> +      modulesModule = { config._module.args = { inherit baseModules modules; }; };

I think you're right, that's already an (internal) contract:
```
❯ rg 'noUserModules'
lib/eval-config.nix
90:  noUserModules = evalModulesMinimal ({
99:        inherit noUserModules baseModules extraModules modules;
104:  nixosWithUserModules = noUserModules.extendModules { modules = allUserModules; };

modules/system/activation/specialisation.nix
1:{ config, lib, pkgs, extendModules, noUserModules, ... }:
48:            else noUserModules.extendModules;
```
