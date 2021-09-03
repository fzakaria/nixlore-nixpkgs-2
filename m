From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flakes: add a module list and the script to create it
Date: Fri, 03 Sep 2021 13:29:45 +0000
Message-ID: <136517.c912541509@nixpkgs.nixlore.dev>
In-Reply-To: <136517@nixpkgs.nixlore.dev>
References: <136517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136517#issuecomment-912541509
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see how this pr slightly improves ease of use, but I don't think it outweighs the costs.
> 
>     * This list can go out of date.

There'd be instructions to run the script everytime a module is added to the list


>     * The modules go from having 1.5 name to 2.5 names: file name, nixosModules name and often an `enable` option path. If the goal is to rename modules entirely, to remove the needless hierarchy, I'd support that.
> 
>     * Exposing these in the flake suggests that they're a dependable interface, but they're not.
> 


> 
> The problem was with the undeclared `inputs` and its solution does not require this pr.
> 
> Did you try using the lexical scope? `specialArgs` should be unnecessary when you can use the lexical scope instead. Previously this often wasn't an option because most tools expected configs in separate files, so we have to do some unlearning :).
> 
> ```diff
> -  outputs = { self, nixpkgs, mynixpkgs }: {
> +  outputs = inputs@{ self, nixpkgs, mynixpkgs }: {
> 
>      nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
>        system = "x86_64-linux";
>        modules = [
>          mynixpkgs.nixosModules.pipewire-pipewire
> -        ({ pkgs, inputs, ... }: {
> +        ({ pkgs, ... }: {
>            disabledModules = [ "services/desktops/pipewire/pipewire.nix" ];
> ```

Thanks, this does work. i assume `specialArgs = { inherit inputs; };` is still needed when importing a another config file with `imports...inputs` in it.

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.mynixpkgs.url = "github:Artturin/nixpkgs/pipewirejackldpath";
  #inputs.mynixpkgs.url = "path:../nixgits/my-nixpkgs";

  outputs = inputs@{ self, nixpkgs, mynixpkgs }: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, ... }: {
          disabledModules = [ "services/desktops/pipewire/pipewire.nix" ];

          imports = [ "${inputs.mynixpkgs}/nixos/modules/services/desktops/pipewire/pipewire.nix" ];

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

Could someone with flakes knowledge add it to the wiki page?
https://nixos.wiki/wiki/Flakes

I'll add the method to override modules to here
https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes
