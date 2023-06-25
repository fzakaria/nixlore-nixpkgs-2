From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sun, 25 Jun 2023 15:15:28 +0000
Message-ID: <225513.c1606129212@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1606129212
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome work, tested it with my personal project 

- expr
```nix
6 │ juliaWithPakcges =
=   5 │ │ inputs.nixpkgs-julia.legacyPackages.${pkgs.system}.julia_19.withPackages
    4 │ │ │ [
    3 │ │ │ │ "Plots"
    2 │ │ │ │ "JSON3"
    1 │ │ │ │ "Pluto"
   20 │ │ │ ]
    1 │ ;
```
- running outputs:
```
import Pluto
[ Info: Precompiling Pluto [c3e4b0f8-55cb-11ea-2926-15256bba5781]
┌ Info:
│
│     Welcome to Pluto v0.19.26 🎈
│     Start a notebook server using:
│
│   julia> Pluto.run()
│
│     Have a look at the FAQ:
│     https://github.com/fonsp/Pluto.jl/wiki
└
```
