From: "rupurt" <rupurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Tue, 06 Feb 2024 08:34:29 +0000
Message-ID: <248547.c1929015783@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1929015783
X-GitHub-Login: rupurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SemMulder it could be an override on the interpreter package. So only set when you run `python ...`. 

I currently do something similar in my dev shell so that `LD_LIBRARY_PATH` isn't shell wide. I create a `bin/python` wrapper script:

```shell
#!/bin/sh

export LD_LIBRARY_PATH=${NIX_PYTHON_LD_LIBRARY_PATH}
export DYLD_LIBRARY_PATH=${NIX_PYTHON_LD_LIBRARY_PATH}

.venv/bin/python "$@"
```

And I use a `postShellHook` to prefix `PATH` to load with `python` wrapper script

```nix
  pythonLDLibs =
        pkgs.lib.optionals (pkgs.stdenv.isLinux) [pkgs.stdenv.cc.cc.lib]
        ++ [
          pkgs.taglib
          pkgs.openssl
          pkgs.libxml2
          pkgs.libxslt
          pkgs.libzip
          pkgs.zlib
        ];
  # ... 
  devShells.default = pkgs.mkShell {
     # ...
        NIX_PYTHON_LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath pythonLDLibs;
        venvDir = ".venv";
        postShellHook = ''
          export PATH=$(realpath .)/bin:$PATH
        '';
  }
```
