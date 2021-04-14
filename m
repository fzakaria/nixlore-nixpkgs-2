From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 03:23:11 +0000
Message-ID: <117881.rc612910054@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc612800828@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc612800828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612910054
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,211 +1,154 @@
> [...]
> +  # CMake is used to build the vendored dependencies, not Julia itself.
> +  dontUseCmakeConfigure = true;
> +  enableParallelBuilding = true;
>    preBuild = ''
> -    sed -e '/^install:/s@[^ ]*/doc/[^ ]*@@' -i Makefile
> -    sed -e '/[$](DESTDIR)[$](docdir)/d' -i Makefile
> -    export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
> +    makeFlagsArray+=(TAGGED_RELEASE_BANNER="Nix build: https://nixos.org")

Julia handles this according to its own logic, all this does is replaces the part which for an official releases says something like “Official release: https://julialang.org”. This is what it looks like for v1.6.0 using this expression:

```
haneda> /nix/store/5vwmi3gyd7vyjwsxlnx4h16akx1fi99h-julia-1.6.0/bin/julia
               _
   _       _ _(_)_     |  Documentation: https://docs.julialang.org
  (_)     | (_) (_)    |
   _ _   _| |_  __ _   |  Type "?" for help, "]?" for Pkg help.
  | | | | | | |/ _` |  |
  | | |_| | | | (_| |  |  Version 1.6.0 (2021-03-24)
 _/ |\__'_|_|_|\__'_|  |  Nix build: https://nixos.org
|__/                   |

julia>
```
