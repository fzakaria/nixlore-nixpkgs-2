From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Sat, 03 Aug 2024 16:59:14 +0000
Message-ID: <249364.c2267048906@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2267048906
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GimmeDataNow Sorry for the delayed answer, I was a bit busy. The original draft PR was probably difficult to use without using my fork directly. But I recently updated the PR, it is now just a simple NixOS module. One should be able to copy the directory `nixos/modules/services/desktops/espanso-capdacoverride` of my PR. If you store that directory in the same directory as your `flake.nix`, you probably should be able to get it working via something like the following in your `flake.nix` (untested!):
> 
> 
> 
> ```
> 
> …
> 
>     nixpkgs.lib.nixosSystem {
> 
>       …
> 
>       modules = [
> 
>         …
> 
>         ./espanso-capdacoverride
> 
> 
> 
>         ({ config, ... }: {
> 
>           nixpkgs.overlays = [
> 
>             (final: prev: {
> 
>               _espanso-orig = prev.espanso;
> 
>               espanso = config.programs.espanso-capdacoverride.packageOverriden;
> 
>             })
> 
>           ];
> 
> 
> 
>           programs.espanso-capdacoverride = {
> 
>             enable = true;
> 
>             package = pkgs._espanso-orig;
> 
>           };
> 
>         })
> 
>         …
> 
>       ]
> 
>       …
> 
>     }
> 
> …
> 
> ```
> 
> With this, other modules can simply use `pkgs.espanso` to reference the correctly wrapped espanso.

That's amazing! I assume it's just waiting for merge, etc....
