From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introducing lib.symbols
Date: Sun, 07 Aug 2022 15:24:22 +0000
Message-ID: <182320.rc939684338@nixpkgs.nixlore.dev>
In-Reply-To: <182320.rc926451107@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev> <182320.rc926451107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320#discussion_r939684338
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

At least Haskell will tell you what the problem is, whereas `lib.symbols` can't tell you that you're using a symbol from the wrong file. It just fails silently.

Perhaps `lib.symbols` could use the same pattern to distinguish evaluations of `lib`, so that comparisons of symbols from one `lib` don't return `false` but throw an error. This way, the user will have some clue as to what went wrong.
This only truly solves this error for symbols that are put into `lib` itself, but may catch some errors with non-`lib` symbols as well, if they happen to be constructed using different `lib`s.

Even with this improvement, I'm not convinced.
