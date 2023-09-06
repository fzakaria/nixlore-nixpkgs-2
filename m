From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Wed, 06 Sep 2023 06:47:02 +0000
Message-ID: <251299.rc1316811430@nixpkgs.nixlore.dev>
In-Reply-To: <251299.patch.b4ca0a924bb0@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev> <251299.patch.b4ca0a924bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#discussion_r1316811430
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -98,20 +98,26 @@ stageFuns: let
> [...]
> +        adjacentPackages =
> +          let
> +            # search backwards from `stage` for the most recent stage containing packages which execute on `on` and target `for`
> +            seek = stage: { on, for }@args:
> +              if on  == stage.stdenv.hostPlatform &&
> +                 for == stage.stdenv.targetPlatform
> +              then stage
> +              else seek stage.stdenv.__bootPackages args;

So the boot packages relation is like a linked list. What happens if it isn't found? Surely that would be a Nixpkgs internal error, but perhaps reporting it would help out the next person to understand what kind of mistake was made.

```suggestion
              else seek stage.stdenv.__bootPackages or (throw "nixpkgs internal error: Bootstrapping stage with requested host and target platform not found.") args;
```

I don't know if a lack of `__bootPackages` signifies the end of the list, so maybe the above doesn't make sense.

If the end is not observable we'd be looking at a stack overflow error. If you have an alternate solution that is more easily shown to terminate, that might be nice, but I'd accept this anyway because I think it would only happen to Nixpkgs developer who work on the bootstrapping code, and I have a draft nix PR to add stack traces to stack overflows (unlike infinite recursions which already have them). So the risk isn't that bad.
