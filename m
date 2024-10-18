From: "Jegp" <Jegp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Fri, 18 Oct 2024 15:34:20 +0000
Message-ID: <255923.c2422743982@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-2422743982
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, this can be circumvented in `python312Packages` by using an environment and installing jupyter via pip, e. g.
```nix
{ pkgs ? import <nixpkgs> { } }:
let
  pypkgs = pkgs.python312Packages;
in
pkgs.mkShell {
  buildInputs = [
    pypkgs.venvShellHook
    pkgs.autoPatchelfHook
  ];
  venvDir = "./.venv";
  postVenvCreation = ''
    pip install -U jupyter
    autoPatchelf ./.venv
  '';
  postShellHook = ''
    unset SOURCE_DATE_EPOCH
    jupyter notebook
  '';
}
```
