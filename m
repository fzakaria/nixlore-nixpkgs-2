From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:14:32 +0000
Message-ID: <101139.rc510044558@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.afa6c51f27fb@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.afa6c51f27fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510044558
X-GitHub-Login: Profpatsch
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

Doesn’t importing from `lib` instead of `builtins` introduce another indirection? Sounds to me like we can get another small speedup by being explicit about the builtins; otoh that means we need to be careful to not import stuff that’s not supported in old nix versions. 
Maybe worth investigating whether there’s a small evaluation gain there.
