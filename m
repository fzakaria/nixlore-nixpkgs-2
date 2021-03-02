From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia fails to build on macos
Date: Tue, 02 Mar 2021 08:25:37 +0000
Message-ID: <114766.c788718051@nixpkgs.nixlore.dev>
In-Reply-To: <114766@nixpkgs.nixlore.dev>
References: <114766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114766#issuecomment-788718051
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very useful - thanks for investigating - but I tried this on a catalina machine I had and it failed :( I think you must be using nixos-20.03 or earlier.
```
dom@MacBook-Pro depot % $(nix-build '<nixpkgs>' -A julia)/bin/julia
$(nix-build '<nixpkgs>' -A julia)/bin/julia
error: Package ‘julia-1.0.4’ in /nix/store/4gi6vkv28h2c68jaw90dyqnfnypxwx65-nixpkgs-20.09.3341.df8e3bd1109/nixpkgs/pkgs/development/compilers/julia/shared.nix:204 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
and
```
dom@MacBook-Pro depot % nix-channel --list
nix-channel --list
nixpkgs https://nixos.org/channels/nixos-20.03
dom@MacBook-Pro depot % $(nix-build '<nixpkgs>' -A julia)/bin/julia
$(nix-build '<nixpkgs>' -A julia)/bin/julia
               _
   _       _ _(_)_     |  Documentation: https://docs.julialang.org
  (_)     | (_) (_)    |
   _ _   _| |_  __ _   |  Type "?" for help, "]?" for Pkg help.
  | | | | | | |/ _` |  |
  | | |_| | | | (_| |  |  Version 1.0.4 (2019-05-16)
 _/ |\__'_|_|_|\__'_|  |  
|__/                   |

┌ Warning: Terminal not fully functional
└ @ Base client.jl:346
julia> 
```
This is a really old version of julia - I guess we can look at the diff between 20.03 and 20.09 and unstable.
