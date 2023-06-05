From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 05 Jun 2023 06:06:41 +0000
Message-ID: <225513.c1576099854@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1576099854
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be convenient to make augmentedRegistry an argument of julia-modules/default.nix

Agreed.

I don't have a particular criticism for this PR, because you did the same way as mach-nix, which pulled the whole https://github.com/codedownio/General to be a fetcher-db(at least, it's acceptable).

I was curious about how to schedule the timer to update the General? Once a week? if you make the augmentedRegistry an argument, I will prove this PR.

@thomasjm 
Test failed:
you should update the testing expr: julia.withPackages ["Plots" "JSON3"]';
```
 nix run --impure --expr 'with import ./. {}; julia.withPackages {} ["Plots" "JSON3"]'
error: attempt to call something which is not a function but a set

       at «string»:1:21:

            1| with import ./. {}; julia.withPackages {} ["Plots" "JSON3"]
             |                     ^
```
