From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell: python ImportError: cannot import x, PYTHONPATH is not set
Date: Tue, 12 Oct 2021 10:59:25 +0000
Message-ID: <141359.c940899891@nixpkgs.nixlore.dev>
In-Reply-To: <141359@nixpkgs.nixlore.dev>
References: <141359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141359#issuecomment-940899891
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### problem

`scipy` is installed globally in `/run/current-system/sw/lib/python3.8/site-packages`
```nix
# /etc/nixos/configuration.nix
{
  environment.systemPackages = with pkgs; [
    python38Packages.scipy
  ];
}
```
### solution 1

replace `mkShell` with `(pkgs.python39.withPackages pkgFn).env`

see #132929 and https://nixos.wiki/wiki/Python#withPackages_env
```nix
# shell.nix
{ pkgs ? import <nixpkgs> {} }:
let
  #my-python = pkgs.python38;
  my-python = pkgs.python39;
  my-python-packages = python-packages: with python-packages; [
    scipy
  ];
  python-with-my-packages = my-python.withPackages my-python-packages;
in
python-with-my-packages.env # replacement for pkgs.mkShell
```
### solution 2

in `mkShell`, set `PYTHONPATH=${python-with-my-packages}/${python-with-my-packages.sitePackages}`

see #61144 and https://nixos.wiki/wiki/Python#mkShell
```nix
# shell.nix
{ pkgs ? import <nixpkgs> {} }:
let
  #my-python = pkgs.python38;
  my-python = pkgs.python39;
  my-python-packages = python-packages: with python-packages; [
    scipy
  ];
  python-with-my-packages = my-python.withPackages my-python-packages;
in
pkgs.mkShell {
  buildInputs = [ python-with-my-packages ];
  shellHook = ''
    echo old PYTHONPATH = $PYTHONPATH
    PYTHONPATH=${python-with-my-packages}/${python-with-my-packages.sitePackages}
    echo new PYTHONPATH = $PYTHONPATH

    echo testing scipy
    python -c 'import scipy' && echo ok || echo fail

    echo closing shell
    exit
  '';
}
```
### related

[pkgs/development/interpreters/python/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/default.nix)
```nix
{
  buildEnv = callPackage ./wrapper.nix { python = self; inherit (pythonPackages) requiredPythonModules; };
  withPackages = import ./with-packages.nix { inherit buildEnv pythonPackages;};
}
```
[pkgs/development/interpreters/python/with-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/with-packages.nix)
```nix
{ buildEnv, pythonPackages }:

f: let packages = f pythonPackages; in buildEnv.override { extraLibs = packages; }
```
[pkgs/development/interpreters/python/wrapper.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrapper.nix) calls [pkgs/build-support/buildenv/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/default.nix)

edit: `${python-with-my-packages}/lib/python3.9/site-packages`
to `${python-with-my-packages}/${python-with-my-packages.sitePackages}`
