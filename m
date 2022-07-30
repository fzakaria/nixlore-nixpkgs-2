From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Sat, 30 Jul 2022 13:49:56 +0000
Message-ID: <183904.c1200161310@nixpkgs.nixlore.dev>
In-Reply-To: <183904@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#issuecomment-1200161310
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Click to expand
When testing this:
```nix
{
  inputs = {
    nixpkgs = { url = "github:wegank/nixpkgs/console-eo"; };
    # nixpkgs = { url = "github:nixos/nixpkgs"; };
  };

  outputs = { self, nixpkgs, ... }:
    let
      nixosSystem = args: nixpkgs.lib.nixosSystem (args // rec {
        system = args.system or "x86_64-linux";
        modules = assert (builtins.isList args.modules); [
          ({ ... }: {
            i18n.defaultLocale = "eo";
            console.useXkbConfig = true;
            # console.keyMap = "colemak";
            documentation.enable = false;
            services.getty.autologinUser = "root";
            services.xserver = {
              enable = true;
              autorun = false;
              displayManager.startx.enable = true;
              layout = "us";
              xkbVariant = "colemak";
            };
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
with  `nixos-rebuild build-vm` I'm getting the following when trying to input something in qemu:

![2022-07-30-15:42:57](https://user-images.githubusercontent.com/4656860/181917260-b35d9103-1dfa-4483-9148-c644bd55c865.png)

With `layout = "fr";` it just silently swallows all input.

So I'm curious, is this actually broken or just some qemu oddity?

Edit: and now it suddenly works, so false alarm?
