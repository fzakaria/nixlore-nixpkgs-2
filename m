From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Wed, 20 Apr 2022 15:52:58 +0000
Message-ID: <168327.rc854301312@nixpkgs.nixlore.dev>
In-Reply-To: <168327.rc851625629@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.rc851625629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r854301312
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

Yes, what I'm saying is, keep the old function as it is, introduce the new one without exposing it.
