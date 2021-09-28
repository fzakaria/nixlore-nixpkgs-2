From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Tue, 28 Sep 2021 15:23:41 +0000
Message-ID: <131205.rc717693167@nixpkgs.nixlore.dev>
In-Reply-To: <131205.patch.681758d41588@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev> <131205.patch.681758d41588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#discussion_r717693167
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -195,6 +195,30 @@ rec {
> [...]
> +    , throwOnDepthLimit ? true
> +    }:
> +      assert builtins.isInt depthLimit;
> +      let
> +        transform = depth:
> +          if depthLimit != null && depth > depthLimit then
> +            if throwOnDepthLimit
> +              then throw "Exceeded maximum eval-depth limit of ${toString depthLimit} while trying to pretty-print with `generators.withRecursion'!"

nit: this isn't pretty-printing, is it?
