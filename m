From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: 0.3.2 -> 0.3.3
Date: Thu, 12 May 2022 16:52:35 +0000
Message-ID: <172712.c1125217586@nixpkgs.nixlore.dev>
In-Reply-To: <172712@nixpkgs.nixlore.dev>
References: <172712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172712#issuecomment-1125217586
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish I had a more minimal example right now, but this is how I tested it:

Assuming nix-direnv is installed locally, and in a temp directory:

Contents of `.envrc`:
```
use flake
```

Contents of `flake.nix`:
```
{
  description = "Flake to manage project";

  inputs = {
    nixpkgs.url = "github:willcohen/nixpkgs/clojupyter-0.3.3";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
      jupyterWithClojupyter = pkgs.jupyter.override {
      definitions = {
        clojure = pkgs.clojupyter.definition;
      };
      };
    in {
      devShell = pkgs.mkShell {
        buildInputs = with pkgs; [
          jupyterWithClojupyter
        ];
      };
      devShells = {
        jdk = self.devShell;
      };
    });
}
```

In that directory, to switch to the local environment:
```
$ direnv allow
$ jupyter notebook
```

From there, jupyter notebook should start and generate a URL to be loaded, at which point a new notebook can be created or loaded with a Clojupyter kernel.

![image](https://user-images.githubusercontent.com/5185341/168127964-46e1c320-3ec1-43cd-95a6-5a2f0694b5bc.png)
