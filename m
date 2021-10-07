From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: avoid sorting on store paths (fix CA stability)
Date: Thu, 07 Oct 2021 10:46:37 +0000
Message-ID: <140619.c937674442@nixpkgs.nixlore.dev>
In-Reply-To: <140619@nixpkgs.nixlore.dev>
References: <140619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140619#issuecomment-937674442
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we assume that the mapping pname -> outPath is injective, i.e. there are no two distinct packages with the same pname?
Then I can imagine
```nix
let
  sortUnique =
    let hasLast = x: xs: if xs != [] && lib.last xs == x then true else false;
    in f: ys: lib.foldl' (xs: x: if hasLast x xs then xs else xs ++ [x]) [] (lib.sort f ys);

  sortedByPNUnique = sortUnique (a: b: a.pname < b.pname);
  sortedUniqueStrings = sortUnique (a: b: a < b);

  mkUniqueOutPaths = pkgs: lib.unique
    (map (p: p.outPath) (sortedByPNUnique (builtins.filter lib.isDerivation pkgs)));
in [...]
```
to have better runtime..

edit: `sortContract` might be a better name for this form of `sortUnique`..
