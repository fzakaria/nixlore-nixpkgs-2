From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Wed, 05 Apr 2023 17:07:05 +0000
Message-ID: <208902.rc1158793334@nixpkgs.nixlore.dev>
In-Reply-To: <208902.rc1060845646@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev> <208902.rc1060845646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902#discussion_r1158793334
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -200,6 +206,11 @@ in
>    config = {
>      system.activationScripts.stdio = ""; # obsolete
>  
> +    system.activationScripts.diff = lib.mkIf config.system.showSystemDiffOnRebuild ''
> +      if [[ -e /run/current-system ]]; then
> +        ${config.nix.package}/bin/nix store diff-closures /run/current-system "$systemConfig"

I don't think it's a good idea to use experimental features like this here. Notably `config.nix.package` is used, meaning that users can (and will) override it to more recent versions that might have broken backwards compatibility (which is allowed for experimental features, and in fact a CLI stabilisation is [being discussed](https://github.com/NixOS/rfcs/pull/136)).

I think it might be okay if we _pin_ the Nix package to some version that we know works as we expect. Of course this then requires manual work to update this pinned version every once in a while.

A neat way to think about this: Experimental features have an inherent cost that somebody has to pay, and it shouldn't be the NixOS users (by trying to use a feature but it might be broken), instead it should be developers (e.g. by having to update the Nix pin manually)
