From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python310Packages.openapi-core fails to build
Date: Sun, 02 Oct 2022 10:22:20 +0000
Message-ID: <194045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194045
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
`nix build .#python310Packages.openapi-core` or build [jupyterWith](https://github.com/tweag/jupyterWith) with rust kernel like this 

**flake.nix**
```
{
  description = "JupyterLab Flake for Rust";

  inputs = {
    jupyterWith.url = "github:tweag/jupyterWith";
    flake-utils.url = "github:numtide/flake-utils";
    nixgl.url = "github:guibou/nixGL";
  };

  outputs = {
    self,
    nixpkgs,
    jupyterWith,
    flake-utils,
    nixgl,
  }:
    flake-utils.lib.eachSystem ["x86_64-linux"] (system: let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [nixgl.overlay] ++ (nixpkgs.lib.attrValues jupyterWith.overlays);
        config.allowUnfree = true;
      };


      iPython = pkgs.kernels.iPythonWith {
        name = "Python-env";
        packages = p: with p;
        [
        ];
        ignoreCollisions = true;
      };

       RustKernel = pkgs.kernels.rustWith {
        name = "Rust";
        packages = with pkgs; [
          openssl
          pkg-config
        ];
      };

      jupyterEnvironment = pkgs.jupyterlabWith {
        kernels = [iPython RustKernel];
      };

      jupyterWrapped = pkgs.writeShellScriptBin "jupyter" ''
        #!/bin/sh
        ${pkgs.nixgl.auto.nixGLDefault}/bin/nixGL ${jupyterEnvironment}/bin/jupyter-lab "$@"
      '';
    in rec {
      apps.jupyterLab = {
        type = "app";
        program = "${jupyterWrapped}/bin/jupyter";
      };
      apps.default = apps.jupyterLab;
      devShells.default = jupyterEnvironment.env;
    });
}
```


### Build log
[link to a gist](https://gist.github.com/anpin/1eed9afd016a3a02109f4f1357e5b4d9)

### Additional context
https://github.com/tweag/jupyterWith/issues/308

### Notify maintainers
@dotlambda 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.11 (Raccoon), 22.11.20220925.79d3ca0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194045
