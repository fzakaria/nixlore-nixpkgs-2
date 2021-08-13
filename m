From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.6.0 -> 3.9.0
Date: Fri, 13 Aug 2021 06:11:15 +0000
Message-ID: <131979.c898216425@nixpkgs.nixlore.dev>
In-Reply-To: <131979@nixpkgs.nixlore.dev>
References: <131979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131979#issuecomment-898216425
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using nix flakes @junkangli replicating shell.nix seems to work without any issue with the below flake file

```
{
  description = "A flake using poetry2nix";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";
  inputs.utils.url = "github:numtide/flake-utils";
  inputs.poetry2nix-src.url = "github:nix-community/poetry2nix";

  outputs = {nixpkgs, utils, poetry2nix-src, self}: utils.lib.eachDefaultSystem (system: 
  let
    pkgs = import nixpkgs { inherit system; overlays = [ poetry2nix-src.overlay ]; };

    infraDevWorkspaceEnv = pkgs.poetry2nix.mkPoetryEnv {
      projectDir = ./.;
      python = pkgs.python39;
      overrides = pkgs.poetry2nix.overrides.withDefaults (
        self: super: {
          arpeggio = super.arpeggio.overridePythonAttrs (
            old: {
              buildInputs = (old.buildInputs or [ ]) ++ [ self.pytest-runner ];
            }
          );
        }
      );
      editablePackageSources = {
        infraDevWorkspace = ./.;
      };
    };
  in {
    devShell = pkgs.mkShell {
      buildInputs = [ infraDevWorkspaceEnv pkgs.python39Packages.pip ];
    };
  });
}
```
