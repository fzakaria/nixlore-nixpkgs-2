From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introducing lib.symbols
Date: Thu, 21 Jul 2022 14:13:53 +0000
Message-ID: <182320.rc926730348@nixpkgs.nixlore.dev>
In-Reply-To: <182320.rc926451107@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev> <182320.rc926451107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320#discussion_r926730348
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/symbols.nix b/lib/symbols.nix
> @@ -0,0 +1,29 @@
> +rec {
> +  /* mkSymbol returns a value that is only comparable to itself. The main
> +     use is to create unique identifiers or labels and enables a form of weak
> +     encapsulation, or information hiding.
> +
> +     The reason this works is that function equality works by comparing the
> +     memory location. So two mkSymbol calls with the same description will
> +     generate two different singletons.

To illustrate the _abuse_; by using the legacy behavior, we lose referential transparency, a prized feature of the Nix language (modulo legacy behavior I guess).

```
cd path-to/nixpkgs
nix repl .

nix-repl> lib.symbols.NOCHROOT == (import ./lib).symbols.NOCHROOT
true

nix-repl> lib.symbols.NOCHROOT == (builtins.getFlake ("git+file://" + toString ./.)).lib.symbols.NOCHROOT
false

```

I'm afraid this won't be the last example.

How about an alternative, also useful definition of symbol?: an abstract identifier that can not be serialized, so that it must be handled by another expression.

Such a value may look like

```nix
{ _type = "symbol"; outPath = throw "nope"; value = "some-name"; }
```

This does require a function to compare symbols, but does not break referential transparency.
