From: "ethanabrooks" <ethanabrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERROR: Could not find a version that satisfies the requirement packaging (from > ERROR: No matching distribution found for packaging
Date: Sun, 14 Aug 2022 20:36:17 +0000
Message-ID: <186352.c1214444691@nixpkgs.nixlore.dev>
In-Reply-To: <186352@nixpkgs.nixlore.dev>
References: <186352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186352#issuecomment-1214444691
X-GitHub-Login: ethanabrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am actually very close to a working implementation. The following works for me:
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
        config = {
          allowUnfree = true;
          cudaSupport = true;
        };
      };
      inherit (pkgs) poetry2nix;
      inherit (poetry2nix) mkPoetryApplication mkPoetryEnv;
      inherit (pkgs.cudaPackages) cudatoolkit;
      inherit (pkgs.linuxPackages) nvidia_x11;
      python = pkgs.python39;
      overrides = pyfinal: pyprev: rec {
        clu = pyprev.buildPythonPackage rec {
          pname = "clu";
          version = "0.0.7";
          src = pyprev.fetchPypi {
            inherit pname version;
            sha256 = "sha256-RJqa8XnDpcRPwYlH+4RKAOos0x4+3hMWf/bv6JNn2ys=";
          };
          buildInputs = with pyfinal; [
            absl-py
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
        ml-collections =
          pyprev.buildPythonPackage
          rec {
            pname = "ml_collections";
            version = "0.1.1";
            src = pyprev.fetchPypi {
              inherit pname version;
              sha256 = "sha256-P+/McuxDOqHl0yMHo+R0u7Z/QFvoFOpSohZr/J2+aMw=";
            };
            buildInputs = with pyfinal; [
              absl-py
              contextlib2
              pyyaml
              six
            ];
            prePatch = ''
              export HOME=$TMPDIR;
            '';
          };
        tensorflow-gpu =
          # Override the nixpkgs bin version instead of
          # poetry2nix version so that rpath is set correctly.
          pyprev.tensorflow-bin.overridePythonAttrs
          (old: {inherit (pyprev.tensorflow-gpu) src version;});
        astunparse = pyprev.astunparse.overridePythonAttrs (old: {
          buildInputs = (old.buildInputs or []) ++ [pyfinal.wheel];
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
      };
      poetryArgs = {
        inherit python;
        projectDir = ./.;
        preferWheels = true;
        overrides = poetry2nix.overrides.withDefaults overrides;
      };
      poetryEnv = mkPoetryEnv poetryArgs;
    in {
      devShell = pkgs.mkShell rec {
        buildInputs = with pkgs; [
          cudatoolkit
          nvidia_x11
          poetry
          poetryEnv
          pre-commit
        ];
        shellHook = ''
          export PYTHONFAULTHANDLER=1
          export PYTHONBREAKPOINT=ipdb.set_trace
          set -o allexport
          source .env
          set +o allexport
          export CUDA_PATH=${cudatoolkit.lib}
          export LD_LIBRARY_PATH=${cudatoolkit.lib}/lib:${nvidia_x11}/lib
          export EXTRA_LDFLAGS="-l/lib -l${nvidia_x11}/lib"
          export EXTRA_CCFLAGS="-i/usr/include"
        '';
      };
      packages.default = mkPoetryApplication poetryArgs;
    };
  in
    utils.lib.eachDefaultSystem out;
}
```
This is my pyproejct.toml:
```
[tool.poetry]
name = "ppo"
version = "0.1.0"
description = ""
authors = ["Logan Walls <2934282+LoganWalls@users.noreply.github.com>", "Ethan Brooks <ethanabrooks@gmail.com>"]

[tool.poetry.dependencies]
python = ">=3.8,<3.11"
jaxlib = "0.3.0"
jax = "0.3.6"
gym-minigrid = "^1.1.0"
dollar-lambda = "^1.1.4"
run-logger = "^0.1.8"
tensorflow-gpu = "^2.9.1"
flax = "^0.5.3"

[tool.poetry.dev-dependencies]

[tool.poetry.scripts]
main = 'ppo:main'

[build-system]
requires = ["poetry-core>=1.0.0"]
build-backend = "poetry.core.masonry.api"
```
However when I add `clu` (`poetry add clu --lock`), I first have to delete this line in `poetry.lock`:
```
etils = {version = "*", extras = ["epy"], optional = true, markers = "extra == \"epath\""}
```
because `etils` depends on itself and this causes an infinite recursion.
Next I get this error:
```
error: builder for '/nix/store/h76j40mzmc0y2bcy50v4lqfigynn32pd-python3.9-ml_collections-0.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/cnnykza37klyikkzb2dwjh1kbhvyhrc9-python3.9-setuptools-61.2.0/lib/python3.9/site-packages/setuptools/installer.py:27: SetuptoolsDeprecationWarning: setuptools.installer is deprecated. Requirements should be satisfied by a PEP 517 installer.
       >   warnings.warn(
       > WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580e4f0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
       > WARNING: Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580e880>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
       > WARNING: Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580eaf0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
       > WARNING: Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580ed60>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
       > WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580ef10>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
       > ERROR: Could not find a version that satisfies the requirement mock (from versions: none)
       > ERROR: No matching distribution found for mock
       > error: Command '['/nix/store/9xnq0r2a14s9qc5c27ppzq1p7j8wqx22-python3-3.9.13/bin/python3.9', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmp7cwx8pw6', '--quiet', 'mock']' returned non-zero exit status 1.
```
