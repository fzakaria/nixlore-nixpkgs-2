From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Fri, 23 Jul 2021 09:30:10 +0000
Message-ID: <131205.rc675428290@nixpkgs.nixlore.dev>
In-Reply-To: <131205.patch.681758d41588@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev> <131205.patch.681758d41588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#discussion_r675428290
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -205,13 +205,23 @@ rec {
> [...]
> -    multiline ? true
> -  }@args: let
> -    go = indent: v: with builtins;
> +    multiline ? true,
> +    /* If this option is not null, `toPretty` will stop evaluating at a certain depth */
> +    depthLimit ? null,
> +    /* If this option is true, an error will be thrown, if a certain given depth is exceeded */
> +    throwOnDepthLimit ? false

I think the `depthLimit` should be set (to a large number, large enough that it won't be encountered in normal cases but still small enough that we can avoid the stack overflow) and `throwOnDepthLimit` should be enabled by default. That way, we get more helpful error messages unless the caller explicitly decides that it would prefer a stack overflow.
