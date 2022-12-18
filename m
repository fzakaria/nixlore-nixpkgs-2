From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: add apply and callWith
Date: Sun, 18 Dec 2022 18:34:03 +0000
Message-ID: <206619.rc1051646337@nixpkgs.nixlore.dev>
In-Reply-To: <206619.rc1051501050@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev> <206619.rc1051501050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619#discussion_r1051646337
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -296,4 +296,32 @@ rec {
> [...]
> +
> +  /* Apply a function to an attrset or potential args, automatically filtering
> +     the set to those the function can accept.
> +     NOTE: This is strictly meant to be used with functions that accept attrsets
> +     as their argument, and is best suited for use with `setFunctionArgs'.
> +
> +     nix-repl> lib.apply ( { x, y }: x + y ) { x = 1; y = 2; z = -1; }
> +     3

I mean, I wouldn't expect that `lib.applyArgs` snippet to work because you've just got a lambda there. Lets review the definition:
```
  applyArgs = f: args: let
    fn = if lib.isFunction f then f else import f;
  in fn ( builtins.intersectAttrs ( lib.functionArgs fn ) args );
```

The note I have about "this is only meant for functions that accept attrsets" was alluding to this a bit.

I'd describe this routine as more of "useful idiom"/short-hand rather than a generalized "works everywhere, do what I mean" utility ( we've got more robust routines for those situations anyways ).
