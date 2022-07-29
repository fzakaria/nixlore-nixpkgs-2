From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Fri, 29 Jul 2022 17:27:53 +0000
Message-ID: <179607.c1199782480@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-1199782480
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonathanReeve have you tried building against a recent commit of nixpkgs?

Building the following with `nixos-rebuild build-vm --flake path:(pwd)#esperanto` seems to work for me:
```
{
  inputs = {
    nixpkgs = { url = "github:nixos/nixpkgs/nixos-unstable-small"; };
  };

  outputs = { self, nixpkgs, ... }:
    let
      nixosSystem = args: nixpkgs.lib.nixosSystem (args // rec {
        system = args.system or "x86_64-linux";
        modules = assert (builtins.isList args.modules); [
          ({ ... }: {
            i18n.defaultLocale = "eo";
            console.keyMap = "colemak";
            programs.fish.enable = true;
            services.getty.autologinUser = "root";
          })
        ] ++ args.modules;
      });
    in
    {
      nixosConfigurations = {
        esperanto = nixosSystem {
          modules = [];
        };
      };
    };
}
```
