From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: fix functionArgs for functors
Date: Tue, 03 Aug 2021 21:20:27 +0000
Message-ID: <131267.rc682110485@nixpkgs.nixlore.dev>
In-Reply-To: <131267.rc682103228@nixpkgs.nixlore.dev>
References: <131267@nixpkgs.nixlore.dev> <131267.rc682103228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131267#discussion_r682110485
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

```nix
{
  functionArgs = f:
    if f ? __functor
    then f.__functionArgs or (lib.functionArgs (f.__functor f))
    else builtins.functionArgs f;
}
```
