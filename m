From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 11:24:50 +0000
Message-ID: <101139.rc510083468@nixpkgs.nixlore.dev>
In-Reply-To: <101139.rc510044558@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.rc510044558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510083468
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -14,9 +14,25 @@
> [...]
> +    elem
> +    generators
> +    head
> +    id
> +    isDerivation
> +    isFunction
> +    mapAttrs
> +    trace;

I had the same thought, but `lib`s top-level attribute set is only evaluated once, so the overhead of this indirection amounts to a single lookup. You really need the repeated evaluation of certain expressions to make this optimization effective.

I'd be in favor of adding more builtins to `lib` for consistency and convenience. I've only done it for ones I got wrong writing the explicit inherits, which, although admittedly a bit arbitrarily, keeps the scope of this PR in check.
