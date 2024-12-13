From: "shpinog" <shpinog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: text-generation-webui
Date: Fri, 13 Dec 2024 19:48:59 +0000
Message-ID: <231810.c2542177505@nixpkgs.nixlore.dev>
In-Reply-To: <231810@nixpkgs.nixlore.dev>
References: <231810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231810#issuecomment-2542177505
X-GitHub-Login: shpinog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @dmadisetti, I'm not sure which debug log you're mentioning, but I can share how I run `text-generation-webui` (and every other python-based ml repo) under nix - although that's not particularly useful for nixpkgs. I just use a standard `shell.nix` like:
>
> ```
> let pkgs = import <nixpkgs> { };
> in (pkgs.mkShell.override { stdenv = pkgs.gcc11Stdenv; }) {
>   buildInputs = [
>     pkgs.cudatoolkit
>     (pkgs.python3.withPackages (ps: [ ps.numpy ps.torch-bin ]))
>     pkgs.virtualenv
>   ];
>   shellHook = ''
>     DIR="${builtins.toPath ./.}"
>     VENV_DIR="$DIR/venv"
>     SOURCE_DATE_EPOCH=$(date +%s) # required for python wheels
>     virtualenv --no-setuptools "$VENV_DIR"
>     export PYTHONPATH="$VENV_DIR/${pkgs.python3.sitePackages}:$PYTHONPATH"
>     export PATH="$VENV_DIR/bin:$PATH"
> 
>     source venv/bin/activate
>   '';
> }
> ```
>
> This creates a non-reproducible environment in which i have cuda, the versions of pytorch and gcc that go with cuda, and after that I just install everything I need with `pip`. I wish I had a cleaner way, though.

It no longer works, unfortunately... on amd, torch gives an error, and to run text-gw, conda is used, which also gives errors.
