From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] path-of-building: 2.31.1 -> 2.31.2, clean up
Date: Wed, 16 Aug 2023 09:17:05 +0000
Message-ID: <249488.rc1295616597@nixpkgs.nixlore.dev>
In-Reply-To: <249488.rc1295613420@nixpkgs.nixlore.dev>
References: <249488@nixpkgs.nixlore.dev> <249488.rc1295613420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249488#discussion_r1295616597
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/path-of-building/default.nix b/pkgs/games/path-of-building/default.nix
> @@ -1,63 +1,66 @@
> [...]
> -
> -  src = fetchFromGitHub {
> -    owner = "ernstp";
> -    repo = "pobfrontend";
> -    rev = "9faa19aa362f975737169824c1578d5011487c18";
> -    hash = "sha256-zhw2PZ6ZNMgZ2hG+a6AcYBkeg7kbBHNc2eSt4if17Wk=";
> -  };
> +  data = stdenv.mkDerivation(finalAttrs: {

Just FYI @hmenke 

The `finalAttrs` pattern will let you remove the `rec` keyword ([see its implementation in Nix](https://github.com/NixOS/nix/blob/2d1d81114d72ace89ce08cd3bc93f4eb27a2975d/src/libexpr/nixexpr.cc#L121)).

Why is this pattern preferred to `rec` ?

Let's take this simple code example:

```nix
mkDerivation rec {
   foo = 1;
   bar = foo + 1;
}
```

and then `.overrideAttrs(old: { foo = 2; })`, you'll get `{ foo = 2; bar = 2; }` while with `finalAttrs` pattern, it would work correctly because it's a real fixed point.

Let me share a couple of useful links regarding the `finalAttrs` pattern:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Feel free to reach out if you need some assistance.
