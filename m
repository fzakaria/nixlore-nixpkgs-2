From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sat, 17 Oct 2020 22:37:11 +0000
Message-ID: <100861.c711089058@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-711089058
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, it appears my `nixpkgs/mathematica` branch does work when executing `mathematica` in a `nix-shell` with the package included. I checked `env` and `USE_WOLFRAM_LD_LIBRARY_PATH` doesn't appear to be set, so I'm at a loss as to why this is happening. To my understanding, the executable should still be wrapped, and doing 
```
$ nix-shell -I nixpkgs=../nixpkgs -p mathematica
```
from a clone of [this](https://github.com/Wulfsta/nixpkgs/tree/mathematica) and then 
```
[nix-shell: ... ]$ mathematica
```
successfully executes the software. Whereas just doing
```
$ nix-shell -p mathematica
```
and 
```
[nix-shell: ... ]$ mathematica
```
fails with the same Qt error. I have also [checked](https://github.com/NixOS/nixpkgs/blob/cfed29bfcb28259376713005d176a6f82951014a/pkgs/applications/science/math/mathematica/default.nix) to make sure #100056 is included in the  [channel](https://status.nixos.org/).
