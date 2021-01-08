From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # pkgs broken and overlay without effect
Date: Fri, 08 Jan 2021 20:20:07 +0000
Message-ID: <108773.c756979569@nixpkgs.nixlore.dev>
In-Reply-To: <108773@nixpkgs.nixlore.dev>
References: <108773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108773#issuecomment-756979569
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the issue closed?

----

Could you show me your working example of the overlay (I cannot get the point/cannot get it running)?
- `self = python38Full;` would mean that `[pkgs.]python38Full `be not defined if `pkgs` will be defined after the `overlay` // but the overlay has to be defined before the pkgs import?

----

Could you tell me, why pandas is not working `python38Full` but for `python38` if it would be the **same** pkg?
- I would expect both to fail and not only one (openblas is a fact for both pkgs, no?)

----

 Why will any py-pkgs in extraLibs not be recognized for `python38Full` but for `python38` (fails for `python38Full` independent of the `nixpkgs` channel [with openblas-0.3.12, too])

- here NO self is explicitly used, is it?
```
{ pkgs ? import (fetchTarball https://github.com/nixos/nixpkgs/archive/nixpkgs-unstable.tar.gz) {} }:
#{ pkgs ? import <nixpkgs> {} }:
let
  #python3 = pkgs.python38.buildEnv.override {
  python3 = pkgs.python38Full.buildEnv.override {
    extraLibs = [ 
        pkgs.python38Packages.pandas 
        #pkgs.python38Full.pkgs.pandas 
        ];
  };
in let
envPy =  pkgs.mkShell {
    name = "shellPy";
    buildInputs = [ python3 ];
    shellHook = ''
                echo ""
                ${python3}/bin/python -c "import pandas as pd; print(pd.__version__) "
                '';
} ;
in 
envPy
```
results in:
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'pandas'
```
