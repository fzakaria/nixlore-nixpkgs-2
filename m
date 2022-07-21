From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introducing lib.symbols
Date: Thu, 21 Jul 2022 09:18:08 +0000
Message-ID: <182320.rc926451107@nixpkgs.nixlore.dev>
In-Reply-To: <182320.patch.69678f2e2188@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev> <182320.patch.69678f2e2188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320#discussion_r926451107
X-GitHub-Login: pennae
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

that's not actually true, functions always compare unequal. what you're (ab)using here is some legacy support behaviour: https://github.com/NixOS/nix/blob/master/src/libexpr/eval.cc#L2350
