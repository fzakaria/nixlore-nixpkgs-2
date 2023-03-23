From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python's pip downloads prebuilt binaries that don't work
Date: Thu, 23 Mar 2023 19:48:10 +0000
Message-ID: <142383.c1481800175@nixpkgs.nixlore.dev>
In-Reply-To: <142383@nixpkgs.nixlore.dev>
References: <142383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142383#issuecomment-1481800175
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heitorPB agreed. I've found that [in this case](https://github.com/duqtools/duqtools/issues/496) adding the following to my `flake.nix` convinces pre-commit to build ruff, which works.
```
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.pre-commit
            pkgs.rustc  # for ruff
            pkgs.cargo  # for ruff
          ];
          shellHook = ''
            export PIP_NO_BINARY="ruff"
            '';
        };
      });
```

But it seems like it would be much better to somehow get it to use `pkgs.ruff` instead.
