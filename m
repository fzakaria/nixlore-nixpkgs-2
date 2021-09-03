From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flakes: add a module list and the script to create it
Date: Fri, 03 Sep 2021 00:44:35 +0000
Message-ID: <136517.c912164212@nixpkgs.nixlore.dev>
In-Reply-To: <136517@nixpkgs.nixlore.dev>
References: <136517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136517#issuecomment-912164212
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure the infinite recusion has much more to do with the way `inputs` is (maybe not) being propagated through to the nixos configuration.
> 
> This is the same behavior I'd expect to see if someone added `inputs` to their module function args without actually configuring things properly so that `inputs` is actually passed in (for example, I don't see this in the config you posted...)

Thanks, this works
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.mynixpkgs.url = "github:Artturin/nixpkgs/moduleflakes";
  #inputs.mynixpkgs.url = "path:../nixgits/my-nixpkgs";

  outputs = { self, nixpkgs, mynixpkgs }@inputs: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        #mynixpkgs.nixosModules.pipewire-pipewire
        ({ pkgs, inputs, ... }: {
          disabledModules = [ "services/desktops/pipewire/pipewire.nix" ];

          imports = [ inputs.mynixpkgs.nixosModules.pipewire-pipewire ];

          services.pipewire.enable = true;

          users.users.user = {
            password = "user";
            isNormalUser = true;
          };
        })
      ];
    };
  };
}
```
and `imports = [ "${inputs.mynixpkgs}/nixos/modules/services/desktops/pipewire/pipewire.nix" ];` works too.
