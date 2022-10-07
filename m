From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lazyFunction: init
Date: Fri, 07 Oct 2022 21:53:10 +0000
Message-ID: <194514.rc990519867@nixpkgs.nixlore.dev>
In-Reply-To: <194514.rc990479153@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev> <194514.rc990479153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514#discussion_r990519867
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +471,41 @@ rec {
> [...]
> +      (args:
> +        f
> +          (mapAttrs
> +            (k: _: args.${k})
> +            (functionArgs f)
> +          )
> +      )
> +      (functionArgs f) ;

That could be a problem if someone uses `lazyFunction` to construct another function where constant functions are a valid argument.
