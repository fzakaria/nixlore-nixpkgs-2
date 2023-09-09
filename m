From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between multiple packages' LICENSE file
Date: Sat, 09 Sep 2023 17:52:48 +0000
Message-ID: <254265.c1712565555@nixpkgs.nixlore.dev>
In-Reply-To: <254265@nixpkgs.nixlore.dev>
References: <254265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254265#issuecomment-1712565555
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce with this:
```nix
# flake.nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  outputs = { self, nixpkgs }: {
    nixosConfigurations.config = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        {
          # needed to satisfy assertions
          imports = [ /etc/nixos/hardware-configuration.nix ];
          boot.loader.grub.devices = [ "/again/just/so/it/doesnt/error/out" ];
          environment.systemPackages =
            with nixpkgs.legacyPackages."x86_64-linux"; [ xmlformat flutter ];
        }
      ];
    };
  };
}

```

`nixos-rebuild build --flake ./flake.nix#config --impure -v`

Please post the relevant part of your config.
