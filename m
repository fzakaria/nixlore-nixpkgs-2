From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evaluation fails when pinning the nixpkgs flake to the one used to build the system
Date: Tue, 23 Feb 2021 12:39:54 +0000
Message-ID: <114112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114112
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to pin the `nixpkgs` flake to the version used to build the system, as described here: https://www.tweag.io/blog/2020-07-31-nixos-flakes/

This is the relevant part of my configuration flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
  };
  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hardware-configuration.nix
        ./configuration.nix
        {
          # Pin nixpkgs to the version used to build the system
          registry.nixpkgs.flake = nixpkgs;
        }
      ];
    };
  };
}
```

Rebuilding the system fails with `registry.nixpkgs.flake = nixpkgs;`:
```
➜  nixos sudo nixos-rebuild --flake .#desktop switch
building the system configuration...
error: --- EvalError -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
at: (484:73) in file: /nix/store/rmifrshhvpfwqhnmqpmc3iwrfzzgay9d-source/lib/tests/misc.nix

   483|     let
   484|       deriv = derivation { name = "test"; builder = "/bin/sh"; system = builtins.currentSystem; };
      |                                                                         ^
   485|     in {

attribute 'currentSystem' missing
(use '--show-trace' to show detailed location information)
```

After removing `registry.nixpkgs.flake = nixpkgs;`, everything works fine, but I find myself cloning the nixpkgs repo over and over again when using `nix shell` etc.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114112
