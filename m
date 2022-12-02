From: "Clindbergh" <Clindbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace requires a tgz archive that is unavailable to download
Date: Fri, 02 Dec 2022 06:20:03 +0000
Message-ID: <199320.c1334812794@nixpkgs.nixlore.dev>
In-Reply-To: <199320@nixpkgs.nixlore.dev>
References: <199320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199320#issuecomment-1334812794
X-GitHub-Login: Clindbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blablablerg, @l0b0: You can use an older version of this package with this [`flake.nix`](https://www.tweag.io/blog/2020-05-25-flakes/) (conveniently managed with [`direnv`](https://github.com/nix-community/nix-direnv)):
```
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-citrix.url = "github:nixos/nixpkgs/a157a5de1b07b7af930d4eae12a3d70cf4f35d96";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = inputs: inputs.flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import inputs.nixpkgs { inherit system; };
      citrixPkgs = import inputs.nixpkgs-citrix { inherit system; config.allowUnfree = true; };
    in
    {
      devShells.default = pkgs.mkShell {
        nativeBuildInputs = with pkgs; [ citrixPkgs.citrix_workspace ];
      };
    }
  );
}
```
Or spawn a shell with the older version:
```
nix run --impure nixpkgs#citrix_workspace -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/a157a5de1b07b7af930d4eae12a3d70cf4f35d96.tar.gz
```
Then run `wfica <dot-ica-file>`.
