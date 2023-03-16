From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Mar 2023 18:54:33 +0000
Message-ID: <209870.c1472579610@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1472579610
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it though? I thought it has a stdenv rebuild almost every day so far, so big jobset didn't seem appropriate yet.

The previous build [passed everything on `x86_64-linux`](https://hydra.nixos.org/eval/1791719#tabs-now-succeed).  The current jobset [passed everything on `aarch64-linux`](https://hydra.nixos.org/eval/1792023#tabs-now-succeed), and [hit a timeout](https://hydra.nixos.org/build/212499281) on `clang` for `x86_64-linux` but otherwise passed.

So yeah, I would like a larger jobset please.  And a larger timeout.

We can troubleshoot the Hydra timeout issue in parallel with the next cycle.

Edit: confirmed, the timeout is the only remaining issue:

```
$ git rev-parse HEAD
73e9546bf55058bd7aa4a44ad5006c143f39afa1

$ nix-instantiate nixos/release-small.nix --system aarch64-linux -A tested
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/4ii5fdpj173xbmlis12bb9507yvbn2g9-nixos-23.05pre56789.gfedcba.drv

$ nix-build nixos/release-small.nix --system aarch64-linux -A tested
/nix/store/vw4qjkfkjnp275vh32vpskrb1ycrrfh1-nixos-23.05pre56789.gfedcba

$ nix-instantiate nixos/release-small.nix --system x86_64-linux -A tested
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/4ii5fdpj173xbmlis12bb9507yvbn2g9-nixos-23.05pre56789.gfedcba.drv

$ nix-build nixos/release-small.nix --system x86_64-linux -A tested
/nix/store/vw4qjkfkjnp275vh32vpskrb1ycrrfh1-nixos-23.05pre56789.gfedcba
```
