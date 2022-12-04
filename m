From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sun, 04 Dec 2022 08:04:25 +0000
Message-ID: <204303.c1336345218@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1336345218
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't believe they are hidden, properly speaking. Anyone can access them by the cumbersome inherit mechanism.

That's what I mean.

> I do not like the currently huge top-level file and its propensity to scramble the asciibetical ordering.

Note that I said "top-level", not "top-level *file*". I don't care what file they're in but I do want them to be accessible from `pkgs` so that the auto-discovery mechanism, splicing and all the other quirks of `callPackage`'s "just work" with them.

Alternatively, an extra attr that automagically extends the main package set for the purpose of discovering dependencies for that specific package would also be fine in my eyes. i.e.

```Nix
  bar = callPackage ../foo/bar {
    extraPackageSets = [ darwin xorg ];
  }
```

```Nix
{
  stdenv,
  libX11,
  Security,
  ...
}

...
```

> stuff like this should be discouraged/prohibited too
> 
> ```nix
>   keybinder = callPackage ../development/libraries/keybinder {
>     automake = automake111x;
>     lua = lua5_1;
>   };
> ```

In cases like this, I prefer to simply reference `automake111x` and `lua5_1` explicitly in the inputs of the package's function. I.e.

```Nix
{ 
  lib,
  stdenv,
  automake111x,
  lua5_1,
  ...
}:

let
  lua = lua5_1;
  automake = automake111x;
in

stdenv.mkDerivation {
  nativeBuildInputs = [ automake lua ];
}
```

(Or just in-line without the let.)

IMO, we should have as little logic as possible in `all-packages`.
