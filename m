From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: comfyui
Date: Tue, 30 Jan 2024 04:07:49 +0000
Message-ID: <227006.c1916037740@nixpkgs.nixlore.dev>
In-Reply-To: <227006@nixpkgs.nixlore.dev>
References: <227006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227006#issuecomment-1916037740
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was meaning to try ComfyUI for a few months now and had this post bookmarked...

@nonetrix if you haven't looked at #268378 I suggest you taking a gander. If you don't know how to use it or don't want to use it that way until it's merged you could just clone [ComfyUI](https://github.com/comfyanonymous/ComfyUI) and make a flake or a shell there with the packages listed in their README.

Here's a flake example using nix python packages:
```nix
{
  inputs = {
    utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, utils }: utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShell = pkgs.mkShell {
        buildInputs = with pkgs; [
          python311
          python311Packages.accelerate
          python311Packages.torchWithRocm
          python311Packages.torchsde
          python311Packages.torchvision
          python311Packages.torchaudio
          python311Packages.einops
          python311Packages.transformers
          python311Packages.safetensors
          python311Packages.aiohttp
          python311Packages.pyyaml
          python311Packages.pillow
          python311Packages.scipy
          python311Packages.tqdm
          python311Packages.psutil
        ];
      };
    }
  );
}
```
And here so you can install your packages using `pip`:
```nix
{
  inputs = {
    utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, utils }: utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShell = pkgs.mkShell {
        LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib";

        buildInputs = with pkgs; [
          python311
          python311Packages.pip
        ];

        shellHook = ''
          # Tells pip to put packages into $PIP_PREFIX instead of the usual locations.
          # See https://pip.pypa.io/en/stable/user_guide/#environment-variables.
          export PIP_PREFIX=$(pwd)/_build/pip_packages
          export PYTHONPATH="$PIP_PREFIX/${pkgs.python3.sitePackages}:$PYTHONPATH"
          export PATH="$PIP_PREFIX/bin:$PATH"
          unset SOURCE_DATE_EPOCH
        '';
      };
    }
  );
}
```
