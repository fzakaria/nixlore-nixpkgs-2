From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Sat, 16 Apr 2022 16:18:17 +0000
Message-ID: <168327.rc851646543@nixpkgs.nixlore.dev>
In-Reply-To: <168327.rc851625629@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.rc851625629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r851646543
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -242,30 +242,21 @@ rec {
> [...]
> -            if isAttrs v then mapAttrs (const evalNext) v
> -            else if isList v then map evalNext v
> -            else transform (depth + 1) v;
> -      in
> -        mapAny 0;
> +  withRecursionLimit = maxDepth: fn:
> +    let
> +      wrapper = { value, depth }: fn {

That's not really viable here unfortunately - the old version took an object to be inspected, and the new one takes a function to be wrapped. I guess we can make a `withRecursionLimit'`, or even a `_withRecursionLimit'`?
