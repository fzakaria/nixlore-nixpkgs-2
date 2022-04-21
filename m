From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Thu, 21 Apr 2022 17:53:19 +0000
Message-ID: <167249.c1105531468@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#issuecomment-1105531468
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably need to use a `callPackage` that is specialised for python, eg. `python3Packages.callPackage`

Thank you for you reply! When I build the package, everything seems to be working fine and without errors:
```
cd pkgs/applications/networking/whoogle-search/
nix-build -E 'with import <nixpkgs> {}; pkgs.python3Packages.callPackage ./default.nix {}'
...
ls -alh result/bin
total 20K
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 .
dr-xr-xr-x 5 root root 4.0K Jan  1  1970 ..
-r-xr-xr-x 1 root root 3.2K Jan  1  1970 whoogle-search
-r-xr-xr-x 1 root root 6.0K Jan  1  1970 .whoogle-search-wrapped
```
But I would like to also test the `nixos/modules/services/networking/whoogle-search.nix` module.

I currently do the development on Archlinux with just Nix package manager installed. Is it even possible to test the Nix module without actually running the NixOS?
