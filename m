From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.vtk_9 not building
Date: Thu, 31 Dec 2020 19:08:35 +0000
Message-ID: <108070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108070
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Trying to build a `nix-shell` with python3Packages.vtk_9 I'm getting this error:
```shell
nix-shell -p 'python3.withPackages (ps: with ps; [ ps.vtk_9 ])' --show-trace                                                     [ ]) (ps: ps; ps.vtk_9 python39.withPackages with 
error: --- TypeError ------------------------------------------------------------------------------------------------------------------------------------------------------ nix-shell
at: (69:16) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/lib/customisation.nix

    68|     let
    69|       result = f origArgs;
      |                ^
    70| 

anonymous function at /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/pkgs/development/libraries/vtk/generic.nix:2:1 called with unexpected argument 'python'
------------------------------------------------------------------------------------ show-trace -------------------------------------------------------------------------------------
trace: while evaluating 'makeOverridable'
at: (67:24) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/lib/customisation.nix

    66|   */
    67|   makeOverridable = f: origArgs:
      |                        ^
    68|     let

trace: from call site
at: (77:41) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/lib/customisation.nix

    76|       # Re-call the function but with different arguments
    77|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
      |                                         ^
    78|       # Change the result of the function call by applying g to it

trace: while evaluating anonymous lambda
at: (77:32) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/lib/customisation.nix

    76|       # Re-call the function but with different arguments
    77|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
      |                                ^
    78|       # Change the result of the function call by applying g to it

trace: from call site
at: (51:5) in file: /home/thiago/.config/nixpkgs/overlays/pkgs/python_overlays.nix

    50|   vtk_9 = python-super.toPythonModule (
    51|     pkgs.vtk_9.override {
      |     ^
    52|       inherit (python-self) python;

trace: while evaluating 'toPythonModule'
at: (73:20) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/pkgs/top-level/python-packages.nix

    72|   # Convert derivation to a Python module.
    73|   toPythonModule = drv:
      |                    ^
    74|     drv.overrideAttrs( oldAttrs: {

trace: from call site
at: (50:11) in file: /home/thiago/.config/nixpkgs/overlays/pkgs/python_overlays.nix

    49| 
    50|   vtk_9 = python-super.toPythonModule (
      |           ^
    51|     pkgs.vtk_9.override {

trace: while evaluating the attribute 'vtk_9'
at: (50:3) in file: /home/thiago/.config/nixpkgs/overlays/pkgs/python_overlays.nix

    49| 
    50|   vtk_9 = python-super.toPythonModule (
      |   ^
    51|     pkgs.vtk_9.override {

trace: while evaluating 'hasPythonModule'
at: (58:21) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/pkgs/top-level/python-packages.nix

    57|   # Check whether a derivation provides a Python module.
    58|   hasPythonModule = drv: drv?pythonModule && drv.pythonModule == python;
      |                     ^
    59| 

trace: from call site
trace: while evaluating 'requiredPythonModules'
at: (61:27) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/pkgs/top-level/python-packages.nix

    60|   # Get list of required Python modules given a list of derivations.
    61|   requiredPythonModules = drvs: let
      |                           ^
    62|     modules = filter hasPythonModule drvs;

trace: from call site
at: (15:13) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/pkgs/development/interpreters/python/wrapper.nix

    14|   env = let
    15|     paths = requiredPythonModules (extraLibs ++ [ python ] ) ;
      |             ^
    16|     pythonPath = "${placeholder "out"}/${python.sitePackages}";

trace: while evaluating the attribute 'passAsFile' of the derivation 'python3-3.8.6-env'
at: (7:7) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/pkgs/build-support/trivial-builders.nix

     6|     stdenv.mkDerivation ({
     7|       name = lib.strings.sanitizeDerivationName name;
      |       ^
     8|       inherit buildCommand;

trace: while evaluating the attribute 'buildInputs' of the derivation 'shell'
at: (7:7) in file: /nix/store/cczavfv0z5fn392v37ypc48555wagvil-source/pkgs/build-support/trivial-builders.nix

     6|     stdenv.mkDerivation ({
     7|       name = lib.strings.sanitizeDerivationName name;
      |       ^
     8|       inherit buildCommand
```
The same problem is not happening with `vtk_7` and `vtk_8`.  The interesting is that with `python3.9` it is building.

**To Reproduce**
Steps to reproduce the behavior:
1. `❯ nix-shell -p 'python3.withPackages (ps: with ps; [ ps.vtk_9 ])' `
2. Shows the error

**Expected behavior**

Create a new nix-shell with `vtk_9` python module.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

I'm using NixOS-unstable with flakes.

**Notify maintainers**

@lheckemann

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
❯ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                          
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.3, NixOS, 21.03.20201229.733e537 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-21.03pre250162.34ad166a830"`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108070
