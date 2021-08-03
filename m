From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: fix functionArgs for functors
Date: Tue, 03 Aug 2021 21:22:59 +0000
Message-ID: <131267.rc682111950@nixpkgs.nixlore.dev>
In-Reply-To: <131267.rc682103228@nixpkgs.nixlore.dev>
References: <131267@nixpkgs.nixlore.dev> <131267.rc682103228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131267#discussion_r682111950
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -334,7 +334,10 @@ rec {
>       has the same return type and semantics as builtins.functionArgs.
>       setFunctionArgs : (a → b) → Map String Bool.
>    */
> -  functionArgs = f: f.__functionArgs or (builtins.functionArgs f);
> +  functionArgs = f:
> +    if f ? __functor
> +    then functionArgs (f.__functor f)
> +    else (f.__functionArgs or builtins.functionArgs f);

As pointed out to me by @blaggacao on IRC, there's a problem with this:
```
nix-repl> functionArgs { __functor = self: { x }: x; }             
{ }
```

And we need to use `f.__functor f` instead
