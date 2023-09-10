From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fixing import bug for built-in hooks
Date: Sun, 10 Sep 2023 07:06:56 +0000
Message-ID: <251418.c1712734724@nixpkgs.nixlore.dev>
In-Reply-To: <251418@nixpkgs.nixlore.dev>
References: <251418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251418#issuecomment-1712734724
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatrixManAtYrService I think you may be able to just define the python version your dev shell uses rather than patching `pre-commit`. This comes from thinking about what the 'system' is for your example. if `pre-commit` is using the wrong python version and you're setting that version in `nix develop` the question that came to mind was "how do you tell pre-commit how to use a different python?". First I look at `override`, and `overrideAttrs` which cover swapping things around at a slight cost on not getting upstream caching for free anymore.

To reproduce I had to adjust somethings in the example `flake.nix` you provided. I need a version of nixpkgs with the bug and to use `overridePythonAttrs` on `pre-commit` to add in just the `makeWrapperArgs` change.
```nix
#flake.nix
{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs?rev=a4832e490d62bdb1e60cab751a9ae38b4431934e";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in rec
      {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.python311
            (pkgs.pre-commit.overrideAttrs (previousAttrs: {
              makeWrapperArgs = ''--set PYTHONPATH $PYTHONPATH'';
            }))
          ];
        };
      });
}
```
`$nix develop` and `pre-commit install && pre-commit run --all --verbose`

This gets us to the mismatch behaviour if we create `.pre-commit-config.yaml` the way you helpfully define above. Note: there is a `overridePythonAttrs` to interact with the `buildPythonPackage` call you may need to use in some other cases.

Updating the python version is ~easy since `pre-commit` takes `python3Packages` as an input. (`python3Packages` has the reference to `python` `buildPythonPackage` depends on)
```nix
#flake.nix
{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs?rev=a4832e490d62bdb1e60cab751a9ae38b4431934e";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in rec
      {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.python311
            # example getting the parens right, you should probably define pre-commit above in the let
            ((pkgs.pre-commit.override{ python3Packages = pkgs.python311Packages; }).overrideAttrs (previousAttrs: {
              makeWrapperArgs = ''--set PYTHONPATH $PYTHONPATH'';
            }))
          ];
        };
      });
}
```
Note you'll probably use `python311Packages.<package-name>` to keep any nix supplied python deps in line with your python3 version. (`propogatedBuildInputs` would probably bring in a valid python version for other python libs the way you had to work around for `pre-commit`)
