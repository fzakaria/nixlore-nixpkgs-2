From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.swifter: 0.304
Date: Sat, 03 Apr 2021 19:26:01 +0000
Message-ID: <90046.c812914207@nixpkgs.nixlore.dev>
In-Reply-To: <90046@nixpkgs.nixlore.dev>
References: <90046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90046#issuecomment-812914207
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it was extremely difficult for me to install swifter, here is how I did it:
flake.nix
```nix
{
    description = "Your desc here";
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    };
    outputs = inputs:
        let 
            nixpkgs = inputs.nixpkgs;
            system = "x86_64-linux";
            pkgs = (import nixpkgs { inherit system; }).pkgs;
        in {
            devShell."${system}" = pkgs.mkShell {
                buildInputs = with pkgs; [ python3Full clangStdenv ];
                shellHook = ''
                  source ./.venv/bin/activate
                  export LD_LIBRARY_PATH=${nixpkgs.lib.makeLibraryPath [pkgs.stdenv.cc.cc]}
                '';
            };
        };
}
```

requirements.txt
```python
#other packages
swifter
```

then the first time, do:
```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

This took me two days as I tried the following things:
- using the method cited above without this line in the shellHook:
```
export LD_LIBRARY_PATH=${nixpkgs.lib.makeLibraryPath [pkgs.stdenv.cc.cc]}
```
this resulted in this error:
```
Traceback (most recent call last):
  ...
    import pandas._libs.window.aggregations as window_aggregations
ImportError: libstdc++.so.6: cannot open shared object file: No such file or directory
```
- then I tried using mach-nix but it has a problem specifically with swifter that causes this error:
```
collision between `/nix/store/zn4ksalrynlx3iwd4d0ldq7aiqn84ysv-python3.8-opencensus-context-0.1.2/lib/python3.8/site-packages/opencensus/common/__pycache__/__init__.cpython-38.pyc' and `/nix/store/2cfyjnic605mjr5j7zck88gk7bkqwpim-python3.8-opencensus-0.7.12/lib/python3.8/site-packages/opencensus/common/__pycache__/__init__.cpython-38.pyc'
```
I opened [an issue](https://github.com/DavHau/mach-nix/issues/255) about it.
- then I tried to build swifter using the things I found on this PR and in [this file](https://github.com/moritzschaefer/nixos-config/blob/master/flake.nix) from the same person
I however didn't succeed in making a correct overlay for python so that work went down the drain too.
- finally I came back to my first idea and user the tips that was mentionned in [this NixOS Discourse question](https://discourse.nixos.org/t/python-package-with-runtime-dependencies/5522/6).

I'm writing this as it might be of use to a future poor soul that wants to install this package.
I lost much more time that this package will never save me but I learned along the way so that's fine ;)
It would be of great use however if this type of info was a bit easier to find in the first place as this is more than frustrating.
