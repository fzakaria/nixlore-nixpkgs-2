From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix flake check fails when pkgs.pre-commit is a dependency
Date: Fri, 27 May 2022 18:43:25 +0000
Message-ID: <174847.c1139934975@nixpkgs.nixlore.dev>
In-Reply-To: <174847@nixpkgs.nixlore.dev>
References: <174847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174847#issuecomment-1139934975
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, there's a way. You can conditionally include the problematic devShell:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells = nixpkgs.lib.optionalAttrs (system != "i686-linux") {
          default = pkgs.mkShell {
            packages = [
              pkgs.pre-commit
            ];
          };
        };
      }
    );
}
```
`flake check` passes on my machine.
