From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix search disable auto update
Date: Wed, 22 Dec 2021 21:34:49 +0000
Message-ID: <151533.c999894356@nixpkgs.nixlore.dev>
In-Reply-To: <151533@nixpkgs.nixlore.dev>
References: <151533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151533#issuecomment-999894356
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really an issue with documentation for flakes.
In the default global registry, `nixpkgs` is an alias for `github:NixOS/nixpkgs`. This means that when you access the flake, it gets the latest commit. This is obviously a problem as you can tell.
You can do something like the following if you're using flakes for your NixOS configuration:
```nix
{ config, lib, pkgs, inputs, ...}:

{
  nix.registry.nixpkgs.flake = inputs.nixpkgs;
  nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
}
```
`inputs` isn't there by default. To get it you must do something like the following:
```nix
    nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ mymodule ];
      specialArgs = { inherit inputs; };
    };
```
The result of evaluating the flake should be cached too, since the commit doesn't change every time.
