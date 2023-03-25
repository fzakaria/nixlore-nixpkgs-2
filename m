From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sat, 25 Mar 2023 11:00:46 +0000
Message-ID: <211603.c1483794848@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1483794848
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using `users.users."gador".shell = pkgs.zsh` and use `programs.zsh.enable = true` in my home-manger config.

My home-manager config is imported as:
```
modules = [
[...]

home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users = userconfig;
        }
]
```
where userconfig is:
```
userconfig =  {
        "gador" = {
          imports = [
            nixvim.homeManagerModules.nixvim
            ../modules/userconfig/gador.nix
          ];
        };
};
```
And the `gador.nix` is further seperated, but contains the `programs.zsh.enable = true` part.

Also I never had an issue with `zsh` not working or not finding stuff in the `NIX`path..
