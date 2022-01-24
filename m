From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib and pkgs.lib loose sync when trying to overlay lib
Date: Mon, 24 Jan 2022 14:26:08 +0000
Message-ID: <156312.c1020155836@nixpkgs.nixlore.dev>
In-Reply-To: <156312@nixpkgs.nixlore.dev>
References: <156312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156312#issuecomment-1020155836
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ony so in your case, something like this should work:

```nix
{
  outputs = { nixpkgs, ... }@inputs: with inputs; let
    lib = nixpkgs.lib.extend (final: prev: {
      licenses = prev.licenses // {
        sspl = prev.licenses.sspl // { shortName = "sspl"; };
      };
    });
  in {
    nixosConfigurations.ony = lib.nixosSystem {
      inherit lib; # might become unnecessary in the future
      system = "x86_64-linux";
      modules = [ ({ lib, ... }: ... lib.licenses.sspl ...) ];
    };
    defaultPackage.x86_64-linux = self.nixosConfigurations.ony.config.system.build.toplevel;
  };
}
```
