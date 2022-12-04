From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Sun, 04 Dec 2022 00:46:06 +0000
Message-ID: <204178.c1336289021@nixpkgs.nixlore.dev>
In-Reply-To: <204178@nixpkgs.nixlore.dev>
References: <204178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178#issuecomment-1336289021
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> `../..` and `self.outPath` seem to be equivalent, both in current Nix and in lazy-trees. Am I missing something?

They seem equivalent, but if the `../..` path value is already in the store, it will be readded with a different name:

```
nix-repl> "${/nix/store/0ccnxa25whszw7mgbgyzdm4nqc0zwnm8-source}"
"/nix/store/dq064mdsf0jg6n5ay442nx1yni7jm1nb-0ccnxa25whszw7mgbgyzdm4nqc0zwnm8-source"

```

> both in current Nix and in lazy-trees.

This was written before lazy trees, and I don't think the lazy tree semantics have been finalized yet, or whether they improve things.

Furthermore I wanted the solution to work well for non-flakes cases.


> I think we'll even want to propagate the whole flake: `nix.registry.nixpkgs.flake = self;`.

I don't think we should even set this. It changes the behavior of `nix flake lock` in a surprising way.

`environment.etc."installer/nixpkgs".symlink = path;` could do the job instead.
