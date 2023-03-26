From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit clobbers python311 PYTHONPATH entries with references to python310 packages
Date: Sun, 26 Mar 2023 17:33:09 +0000
Message-ID: <223275.c1484166377@nixpkgs.nixlore.dev>
In-Reply-To: <223275@nixpkgs.nixlore.dev>
References: <223275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223275#issuecomment-1484166377
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working around this by just commenting `pkgs.pre-commit` in my `flake.nix` whenever I want to run my app, and then re-adding it whenever I want to run pre-commit.

```
        devShells.default = pkgs.mkShell {
          packages = [
            poetry2nix.packages.${system}.poetry
            pkgs.python311Packages.psycopg
            pkgs.python311
            #pkgs.pre-commit
          ];
```

If there's a smarter workaround I'd love to know about it.
