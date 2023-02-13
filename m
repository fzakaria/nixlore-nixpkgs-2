From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lld_14 with clang_14 cannot use libstdc++.so.6: cannot open shared object file: No such file or directory
Date: Mon, 13 Feb 2023 14:12:44 +0000
Message-ID: <215260.c1428006653@nixpkgs.nixlore.dev>
In-Reply-To: <215260@nixpkgs.nixlore.dev>
References: <215260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-1428006653
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! @trofi

Confirmed that the problem has been solved in 123c88b.

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/123c88bcd0acd32c1d224187fd27cc9001b0e1a8";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    {
      nixosConfigurations.container = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules =
          [
            ({ pkgs, ... }: {
              boot.isContainer = true;
              environment.systemPackages = with pkgs; [
                clang_14
                lld_14
              ];
            })
          ];
      };
    };
}
```
