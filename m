From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddyfile gets created differently in unstable compared to 23.05
Date: Thu, 17 Aug 2023 12:55:18 +0000
Message-ID: <249698.c1682237467@nixpkgs.nixlore.dev>
In-Reply-To: <249698@nixpkgs.nixlore.dev>
References: <249698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249698#issuecomment-1682237467
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I've got (with the extra stuff snipped out) is:

`flake.nix`:
```nix
{
  description = "A nix expression to build System";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.05-small";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable-small";
    composer2nix-src = {
      url = "github:svanderburg/composer2nix/v0.0.6";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, composer2nix-src }@inputs:
  let
    system = "x86_64-linux";
    composer-overlay = final: prev: {
      composer2nix = with final; callPackage
        (composer2nix-src.outPath + "/default.nix") { };
    };
    unstable-overlay = final: prev: {
      unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    };
    overlays = [
      (import ./overlays)
      composer-overlay
      unstable-overlay
    ];
    pkgs = import nixpkgs {
      inherit system overlays;
      config.allowUnfree = true;
    };
  in {
    nixosConfigurations.vulcan = nixpkgs.lib.nixosSystem {
      inherit system;
      inherit pkgs;
      specialArgs = inputs;
      modules = [
        ./caddy.nix
      ];
    };
  };
}
```
`caddy.nix`:
```nix
{ lib, config, pkgs, nixpkgs-unstable, ... }:
let
  kodi-template = pkgs.writeTextFile {
    name = "kodi-template.html";
    text = builtins.readFile ./kodi-template.html;
  };
in
{
  disabledModules = [ "services/web-servers/caddy/default.nix" ];
  imports = [ "${nixpkgs-unstable}/nixos/modules/services/web-servers/caddy/default.nix" ];
  services.caddy = {
    enable = true;
    package = pkgs.unstable.caddy;
    globalConfig = builtins.readFile ./global-caddy.conf;
    extraConfig = builtins.readFile ./extra-caddy.conf;

    virtualHosts."<host1>".extraConfig = builtins.replaceStrings
    [ "@kodi-template@" ] [ "${kodi-template}" ] (builtins.readFile
    ./xyz-caddy.conf);

    virtualHosts."<host2>".extraConfig = builtins.readFile ./abc-caddy.conf;
  };
}
```
The custom overlay does not change caddy in any way.
