From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Thu, 06 May 2021 03:33:56 +0000
Message-ID: <121870.rc627054156@nixpkgs.nixlore.dev>
In-Reply-To: <121870.rc627035028@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev> <121870.rc627035028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#discussion_r627054156
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -66,7 +66,7 @@ in rec {
>    # These are the extra arguments passed to every module.  In
>    # particular, Nixpkgs is passed through the "pkgs" argument.
>    extraArgs = extraArgs_ // {
> -    inherit baseModules extraModules modules;
> +    inherit specialArgs baseModules extraModules modules;

My original reasoning was to actually not include `modulesPath` because eval-config sets a default for modulesPath. But I don't really have a reason for why thats a good thing, so I switched to use your patch.

But with this is there any way to access `specialArgs` from an evaluated configuration? Right now you can do `nixosConfigurations.NixOS._module.args` to get all module args. And I would like to be able to access specialArgs that way too. This is useful for re-evaluating modules.
