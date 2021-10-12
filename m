From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkShell: python ImportError: cannot import x, PYTHONPATH is not set
Date: Tue, 12 Oct 2021 10:35:49 +0000
Message-ID: <141359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141359
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scipy works with python38, breaks with python39

### Reproduce
```nix
# shell.test.nix 
{ pkgs ? import <nixpkgs> {} }:
let
  #my-python = pkgs.python37; # ??? will compile numpy (slow!)
  #my-python = pkgs.python38; # works
  my-python = pkgs.python39; # fails

  my-python-packages = python-packages: with python-packages; [ scipy ]; 
  python-with-my-packages = my-python.withPackages my-python-packages;
in
pkgs.mkShell {
  buildInputs = [ python-with-my-packages ];
  shellHook = ''
    echo testing scipy
    python -c 'import scipy' && echo ok || echo fail
    
    echo closing shell
    exit
  '';
}
```
### Actual
```
$ nix-shell shell.test.nix 
testing scipy
ImportError: cannot import name '_ccallback_c' from 'scipy._lib'
(/run/current-system/sw/lib/python3.8/site-packages/scipy/_lib/__init__.py)
fail
closing shell
```
### Maintainers
@FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141359
