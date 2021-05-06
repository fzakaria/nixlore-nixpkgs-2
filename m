From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Thu, 06 May 2021 22:51:01 +0000
Message-ID: <121870.rc627813914@nixpkgs.nixlore.dev>
In-Reply-To: <121870.rc627035028@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev> <121870.rc627035028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#discussion_r627813914
X-GitHub-Login: infinisil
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

I don't think this is a good idea, because it can cause `specialArgs` to be changed by modules, which then wouldn't match what they are used for. E.g. it would be possible to do `_module.args.specialArgs.foo = mkForce "something else"`, but the overridden value wouldn't apply to the actual module arguments.
