From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fixing import bug for built-in hooks
Date: Mon, 04 Sep 2023 15:28:56 +0000
Message-ID: <251418.c1705449605@nixpkgs.nixlore.dev>
In-Reply-To: <251418@nixpkgs.nixlore.dev>
References: <251418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251418#issuecomment-1705449605
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pandas has a nontrivial `.pre-commit-config.yaml`](https://github.com/pandas-dev/pandas/blob/main/.pre-commit-config.yaml).  I've been testing this by adding the following flake to that repo and running its pre-commit hooks.

```nix
{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";

    # switch the comment below to activate the other codebase
    nixpkgs.url = "github:MatrixManAtYrService/nixpkgs?ref=fix-pre-commit";
    # nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {

        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.pre-commit
            pkgs.nodejs
          ];
        };
      });
}

```

Ruff is [still a problem](https://github.com/astral-sh/ruff-pre-commit/issues/22), but it's not a problem for this PR. As for everything else, this PR fixes a wide swath of hooks, all of which previously failed with errors like:
```
Unwanted patterns.......................................................................................Failed
- hook id: unwanted-patterns
- exit code: 1

/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/bin/python3.10: Error while finding module specification for 'pre_commit.languages.pygrep' (ModuleNotFoundError: No module named 'pre_commit')
```

Also, it introduces no new failures.

It seems pretty clear that it's much better than it was before.  I think it can be merged.
