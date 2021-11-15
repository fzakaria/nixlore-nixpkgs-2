From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between nbclient and jupyter_client
Date: Mon, 15 Nov 2021 08:56:19 +0000
Message-ID: <145968.c968668365@nixpkgs.nixlore.dev>
In-Reply-To: <145968@nixpkgs.nixlore.dev>
References: <145968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145968#issuecomment-968668365
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just hit this problem in a flake : 

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-21.05";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system;  };
    in
      {
        devShell.${system} = (pkgs.python3.withPackages (p: [
          p.jupyter
        ])).env;
      };
}
```
