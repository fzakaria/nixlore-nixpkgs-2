From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 06 Apr 2023 04:28:58 +0000
Message-ID: <209870.c1498477135@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1498477135
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs Could this have broken the GCC build for darwin?

@lovesegfault, by design this PR has no effect on `stdenv` eval for darwin:

```
nix@moore:/git/nixpkgs$ git reset --hard 89ab0e405c1ca4bcc480f8ab1f0d740376e3ee09
HEAD is now at 89ab0e405c1c Merge staging-next into staging
nix@moore:/git/nixpkgs$ nix-instantiate . -A stdenv --argstr localSystem aarch64-darwin
/nix/store/dzlhm0jr6pv32zpp9n29bjmcrgs3cads-stdenv-darwin.drv

nix@moore:/git/nixpkgs$ git reset --hard f1f6ca8
HEAD is now at f1f6ca8bcd8d Merge pull request #209870 from amjoseph-nixpkgs/pr/stdenv/external-gcc-bootstrap
nix@moore:/git/nixpkgs$ nix-instantiate . -A stdenv --argstr localSystem aarch64-darwin
/nix/store/dzlhm0jr6pv32zpp9n29bjmcrgs3cads-stdenv-darwin.drv
```

Note the identical hashes.
