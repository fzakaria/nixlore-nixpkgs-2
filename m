From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: fix functionArgs for functors
Date: Tue, 03 Aug 2021 21:41:35 +0000
Message-ID: <131267.rc682121728@nixpkgs.nixlore.dev>
In-Reply-To: <131267.rc682103228@nixpkgs.nixlore.dev>
References: <131267@nixpkgs.nixlore.dev> <131267.rc682103228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131267#discussion_r682121728
X-GitHub-Login: blaggacao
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

[force pushed](https://github.com/NixOS/nixpkgs/compare/c024784605300f4975ed8825dfd3d610c4e694dd..cf8e219b7e3c8933d6301175f2611990c5281ae9)
