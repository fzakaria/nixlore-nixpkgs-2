From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Thu, 11 Jan 2024 16:56:00 +0000
Message-ID: <223064.c1887575808@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1887575808
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > in #255086.
> 
> Doesn't the merging happen after the coercion to this structure?
> 
> ```nix
>   {
>     enable = true;
>     package = pkgs.acl;
>     outputs = {
>       bin = true;
>       man = true;
>     };
>   }
> ```
> 
> EDIT: I suppose you mean it's evidence that such differences are indeed relevant; not a concrete instance where it's necessary to have merging by `outPath`. (and so we agree)

Yes, we merge these structures, but so we might merge two attrsets like these:
```nix
{
  enable = true;
  package = pkgs.foo;
  outputs = {
    "one" = true;
    "two" = true;
  };
}
```
```nix
{
  enable = true;
  package = pkgs.foo;
  outputs = {
    "three" = true;
    "four" = true;
  };
}
```
Where we want to concat the selected outputs, and make sure that the packages are the same.

This doesn't work with the current implementation of  `lib.types.package` as it uses `mergeUniqueOption` which disallows any merging. But if we use `mergeEqualOption`, as I do in that PR, then this merges fine, as long as the two packages are the same (i.e. they have the same outPath).
