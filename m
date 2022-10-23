From: "ed-aka-yaboi" <ed-aka-yaboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text needs libcurl dependency
Date: Sun, 23 Oct 2022 21:31:10 +0000
Message-ID: <146635.c1288205708@nixpkgs.nixlore.dev>
In-Reply-To: <146635@nixpkgs.nixlore.dev>
References: <146635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146635#issuecomment-1288205708
X-GitHub-Login: ed-aka-yaboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue when running nix on manjaro.

I  have this flake::

``` nix
{
  description = "Terminal dev environment";

  inputs = { nixpkgs.url = "github:nixos/nixpkgs/nixos-21.11"; };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          sublime4
	  curl
        ];
      };
    };
}

```

and this flake.lock

``` json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1659446231,
        "narHash": "sha256-hekabNdTdgR/iLsgce5TGWmfIDZ86qjPhxDg/8TlzhE=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "eabc38219184cc3e04a974fe31857d8e0eac098d",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-21.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

I get into the shell with `NIXPKGS_ALLOW_UNFREE=1 nix develop --impure  `

running `subl lol` gives you the errors
