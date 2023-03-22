From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs.python39Packages.cartopy
Date: Wed, 22 Mar 2023 21:15:45 +0000
Message-ID: <220607.c1480271412@nixpkgs.nixlore.dev>
In-Reply-To: <220607@nixpkgs.nixlore.dev>
References: <220607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220607#issuecomment-1480271412
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- python 3.9 should work fine, you just need to compile more dependencies
- nix-env -i is only useful for packages that provide executables, eg has files in ./bin. I can see that cartopy has ./bin/cartopy_feature_download.py . you wont be able to import cartopy via `nix-env -i`

if you want enviroment where you can import cartopy you can use something like this
``` 
cat cartopy.nix 
{ pkgs ? import (fetchTarball "https://github.com/nixos/nixpkgs/archive/c34e72182fa2a19a471014b849430b84fdedfb3d.tar.gz") { } }:
pkgs.mkShell {
  buildInputs = with pkgs;[ (python3.withPackages (ps: [ ps.cartopy ])) ];
}

[kirillvr@osaka:~]$ nix-shell cartopy.nix 

[nix-shell:~]$ python3
Python 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import cartopy
```

meanwhile we'll keep this issue open, until cartopy is fixed on master
