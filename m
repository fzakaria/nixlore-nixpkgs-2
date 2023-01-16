From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 13:07:08 +0000
Message-ID: <210685.c1384030827@nixpkgs.nixlore.dev>
In-Reply-To: <210685@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#issuecomment-1384030827
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is accepted in nix, but maybe something like `julia.withPackagesList` that takes a generated packages list and automates 
``` julia
let
fixpkgs = pkgs: ...
inherit (julia-bin.juliaPackages) juliaPackagesFromList buildJuliaPackage;
juliaPkgs = juliaPackagesFromList (map fixpkgs juliaPkgsList);
juliaPkgsList = import ./env.nix { inherit juliaPkgs fetchurl; };
in julia-bin.withPackages (ps: (lib.mapAttrsToList (name: val: val) juliaPkgs))
```
but as this works in someway I am already happy.

Also I don't understand what triggers the precompiler sometimes it works and sometimes it does not for no apparent reason (and for the same packages no less).
PS: what makes this even more strange is, if I use home-manager to recursively symlink
``` julia
  home.file.".julia" = {
    # HACK seems to enhance the chance of precompilation being picked up
    source = "${julia}/share/julia";
    recursive = true;
  };
```
precompilation seems to not happen at all. Maybe julia gets confused if some directories exists in `~/.julia` but not all.
PPS: symlinking is no reliable solution as it breaks some packages (for me SymPy)
