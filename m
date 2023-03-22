From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs.python39Packages.cartopy
Date: Wed, 22 Mar 2023 21:17:11 +0000
Message-ID: <220607.c1480272821@nixpkgs.nixlore.dev>
In-Reply-To: <220607@nixpkgs.nixlore.dev>
References: <220607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220607#issuecomment-1480272821
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry i just realised you want python3.9

```
cat cartopy.nix 
{ pkgs ? import (fetchTarball "https://github.com/nixos/nixpkgs/archive/c34e72182fa2a19a471014b849430b84fdedfb3d.tar.gz") { } }:
pkgs.mkShell {
  buildInputs = with pkgs;[ (python39.withPackages (ps: [ ps.cartopy ])) ];
}

[kirillvr@osaka:~]$ nix-shell cartopy.nix 

[nix-shell:~]$ python3
Python 3.9.16 (main, Dec  6 2022, 18:36:13) 
[GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import cartopy
```
