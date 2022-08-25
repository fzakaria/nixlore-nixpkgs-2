From: "ethanabrooks" <ethanabrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERROR: Could not find a version that satisfies the requirement packaging (from > ERROR: No matching distribution found for packaging
Date: Thu, 25 Aug 2022 09:50:41 +0000
Message-ID: <186352.c1227037991@nixpkgs.nixlore.dev>
In-Reply-To: <186352@nixpkgs.nixlore.dev>
References: <186352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186352#issuecomment-1227037991
X-GitHub-Login: ethanabrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to resolve this by adding
```nix
          prePatch = ''
            export HOME=$TMPDIR;
            rm -rf docs/
          '';
```
under `ml-collections`. I also needed to add `doCheck = false` under `clu`. Here is the final working version:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    utils,
  }: let
    out = system: let
      pkgs = import nixpkgs {
        inherit system;
      };
      inherit (pkgs) poetry2nix;
      inherit (poetry2nix) mkPoetryEnv;
      python = pkgs.python39;
      overrides = pyfinal: pyprev: rec {
        astunparse = pyprev.astunparse.overridePythonAttrs (old: {
          buildInputs = (old.buildInputs or []) ++ [pyfinal.wheel];
        });
        clu = pyprev.buildPythonPackage rec {
          pname = "clu";
          version = "0.0.7";
          src = pyprev.fetchPypi {
            inherit pname version;
            sha256 = "sha256-RJqa8XnDpcRPwYlH+4RKAOos0x4+3hMWf/bv6JNn2ys=";
          };
          doCheck = false;
          buildInputs = with pyfinal; [
            absl-py
            cached-property
            etils
            flax
            jax
            jaxlib
            ml-collections
            numpy
            packaging
            tensorflow
            tensorflow-datasets
          ];
        };
        etils = pyprev.etils.overridePythonAttrs (old: {
          propagatedBuildInputs =
            builtins.filter (i: i.pname != "etils") old.propagatedBuildInputs;
        });
        # Use cuda-enabled jaxlib as required
        jaxlib = pyprev.jaxlibWithCuda.override {
          inherit
            (pyprev)
            absl-py
            flatbuffers
            numpy
            scipy
            six
            ;
        };
        ml-collections = pyprev.buildPythonPackage rec {
          pname = "ml_collections";
          version = "0.1.1";
          src = pyprev.fetchPypi {
            inherit pname version;
            sha256 = "sha256-P+/McuxDOqHl0yMHo+R0u7Z/QFvoFOpSohZr/J2+aMw=";
          };
          buildInputs = with pyfinal; [mock];
          propagatedBuildInputs = with pyfinal; [absl-py contextlib2 pyyaml six];
          prePatch = ''
            export HOME=$TMPDIR;
            rm -rf docs/
          '';
        };
        tensorflow =
          # Override the nixpkgs bin version instead of
          # poetry2nix version so that rpath is set correctly.
          pyprev.tensorflow-bin.overridePythonAttrs
          {inherit (pyprev.tensorflow) src version;};
      };
      poetryArgs = {
        inherit python;
        projectDir = ./.;
        preferWheels = true;
        overrides = poetry2nix.overrides.withDefaults overrides;
      };
      poetryEnv = mkPoetryEnv poetryArgs;
    in rec {
      devShell = pkgs.mkShell rec {
        buildInputs = with pkgs; [
          poetry
          poetryEnv
        ];
      };
    };
  in
    utils.lib.eachDefaultSystem out;
}
```
with the following pyproject.toml:
```toml
[tool.poetry]
name = "ppo"
version = "0.1.0"
description = ""

[tool.poetry.dependencies]
python = ">=3.8,<3.11"
jaxlib = "0.3.0"
jax = "0.3.6"
tensorflow = "^2.9.1"
flax = "0.5.2"
clu = "^0.0.7"

[tool.poetry.dev-dependencies]

[build-system]
requires = ["poetry-core>=1.0.0"]
build-backend = "poetry.core.masonry.api"
```
and [poetry.lock](https://gist.github.com/ethanabrooks/b0665c2b816e6113f841fa9e68e00032).
