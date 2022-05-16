From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: etc
Date: Mon, 16 May 2022 12:26:04 +0000
Message-ID: <173112.c1127608828@nixpkgs.nixlore.dev>
In-Reply-To: <173112@nixpkgs.nixlore.dev>
References: <173112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173112#issuecomment-1127608828
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @vbgl `why3` works if I force `ocamlPackages` to be `coq.ocamlPackages`... So I believe the problem comes from incompatible versions of `findlib` and/or `num` at use between `coq` and `why3`. I have no clue what is the best way to solve this problem in a clean way.
> 
> I'm a bit surprised, because the hook in `findlib` derivation places and expects plugins and libs to be in a directory determined by `ocaml` version :-/ so I wonder how this could happen.

I think I understood the problem: two concurrent versions of `findlib` are in the environment.
I will try the fix I suggested [here](https://github.com/NixOS/nixpkgs/pull/173112#issuecomment-1127587105) but just for `findlib`
