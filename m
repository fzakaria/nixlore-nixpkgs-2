From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introducing lib.symbols
Date: Sun, 07 Aug 2022 12:53:20 +0000
Message-ID: <182320.rc939663327@nixpkgs.nixlore.dev>
In-Reply-To: <182320.rc926451107@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev> <182320.rc926451107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320#discussion_r939663327
X-GitHub-Login: zimbatm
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

That was the whole point of the symbol, so it cannot clash with another code base that defines a similarly-named symbol.

It's a bit like complaining that two different Haskell Enum symbols defined in different modules aren't inter-operable.
