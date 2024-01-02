From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ~/.conda/etc/profile.d/conda.sh: No such file or directory when running
Date: Tue, 02 Jan 2024 07:15:50 +0000
Message-ID: <189839.c1873681868@nixpkgs.nixlore.dev>
In-Reply-To: <189839@nixpkgs.nixlore.dev>
References: <189839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189839#issuecomment-1873681868
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem too. Here is a flake that fixes it. I'll create a PR too.

```nix
{
  description = "Flake to set up python environment with conda";

  inputs = {
      nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
    };
  in {
    devShells.x86_64-linux.default = pkgs.stdenv.mkDerivation {
      name = "my-shell-environment";
      buildInputs = [ pkgs.conda ];
      shellHook = ''
        set -e
        conda_config_file="$HOME/.conda/etc/profile.d/conda.sh"
        if [ ! -f conda_config_file ]; then
            mkdir -p "$(dirname "$conda_config_file")"
            # `conda-shell` uses `conda.sh` ever run. `conda-install` will overwrite this same file with the conda
            # configuration. So `conda-install` will only be ran if this file does not exist.
            echo "conda-install -u" > "$conda_config_file"
        fi
        echo Entering conda shell...
        conda-shell
        echo Leaving conda shell...
        set +e
      '';
    };
  };
}
```
