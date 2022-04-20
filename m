From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Wed, 20 Apr 2022 15:48:09 +0000
Message-ID: <168327.rc854296171@nixpkgs.nixlore.dev>
In-Reply-To: <168327.rc851625629@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.rc851625629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r854296171
X-GitHub-Login: Profpatsch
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

As I said, I don’t think we should break the API without good cause.
