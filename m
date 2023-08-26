From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fixing import bug for built-in hooks
Date: Sat, 26 Aug 2023 18:03:43 +0000
Message-ID: <251418.c1694424919@nixpkgs.nixlore.dev>
In-Reply-To: <251418@nixpkgs.nixlore.dev>
References: <251418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251418#issuecomment-1694424919
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pre-commit has a "language" called `system` ([docs](https://pre-commit.com/#system)) which lets you bypass pre-commit's encapsulation and just run commands in your "system". 

By setting the pythonpath in the wrapper, we've fixed what we set out to fix.  But we're clobbering pre-commit's idea of what's available in "system".  In my case, I've got python311 in the calling shell, but my `system` hooks are using python310 because that's the version that pre-commit is packaged with.

Perhaps the wrapper needs to either:
- merge the calling environment with the packaged values instead of clobbering the former with the latter
- make note of what's in the env before clobbering it so that `system` hooks can un-clobber

To reproduce:

```nix
# flake.nix
{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:MatrixManAtYrService/nixpkgs?ref=fix-pre-commit";
  };

  outputs = { self, nixpkgs, flake-utils,}:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in rec
      {

        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.python311
            pkgs.pre-commit
          ];
        };
      });
}
```

```yaml
# .pre-commit-hooks.yaml
---
repos:
  - repo: local
    hooks:
      - id: print-python-version
        name: print-python-version
        language: system
        entry: python --version
        pass_filenames: false

default_language_version:
  python: python3.11

```

```
❯ python --version
Python 3.11.4

❯ pre-commit run --verbose
print-python-version.....................................................Passed
- hook id: print-python-version
- duration: 0.02s

Python 3.10.12
```
