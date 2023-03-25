From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sat, 25 Mar 2023 11:09:24 +0000
Message-ID: <211603.c1483796795@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1483796795
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because you set programs.zsh.enable at the home level rather than
at the system level.

I think there are definitely stuff that are lost if you're not doing it at
the system level too, like completions paths.

In the mean time, adding the programs.zsh.enable at the system level would
fix this, but we need to investigate with home manager to see what makes
the most sense in this scenario.

Le sam. 25 mars 2023 à 12:00, Florian ***@***.***> a écrit :

> I am using users.users."gador".shell = pkgs.zsh and use programs.zsh.enable
> = true in my home-manger config.
>
> My home-manager config is imported as:
>
> modules = [
> [...]
>
> home-manager.nixosModules.home-manager
>         {
>           home-manager.useGlobalPkgs = true;
>           home-manager.useUserPackages = true;
>           home-manager.users = userconfig;
>         }
> ]
>
> where userconfig is:
>
> userconfig =  {
>         "gador" = {
>           imports = [
>             nixvim.homeManagerModules.nixvim
>             ../modules/userconfig/gador.nix
>           ];
>         };
> };
>
> And the gador.nix is further seperated, but contains the programs.zsh.enable
> = true part.
>
> Also I never had an issue with zsh not working or not finding stuff in
> the NIXpath..
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1483794848>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRCJZGJNQVHG3FOVJHDW53F6TANCNFSM6AAAAAAUARLREE>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
