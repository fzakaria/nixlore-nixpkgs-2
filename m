From: "Vaisakhkm2625" <Vaisakhkm2625@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: privategpt
Date: Mon, 05 Feb 2024 22:06:22 +0000
Message-ID: <232681.c1928192292@nixpkgs.nixlore.dev>
In-Reply-To: <232681@nixpkgs.nixlore.dev>
References: <232681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232681#issuecomment-1928192292
X-GitHub-Login: Vaisakhkm2625
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am really new to nix, and i made this by adding dependency until it worked.. but hopefully a good starting point
``` nix
# shell.nix

{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    git
    python311
    #pyenv
    stdenv.cc.cc.lib
    #llama-cpp
    libstdcxx5
    poetry
    gnumake
    cmake
    ninja
    gcc
  ];

  shellHook = ''
    # Set up Python 3.11 with pyenv
    #pyenv install 3.11
    #pyenv local 3.11

    # Verify Python version
    python --version

    # Install the dependencies using Poetry
    poetry install --with ui
    poetry install --with local


    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [
        pkgs.stdenv.cc.cc
        ]}
  '';
}


```
now just need to do is, `poetry run python scripts/setup` which will download the models
and `make run` to run it.
