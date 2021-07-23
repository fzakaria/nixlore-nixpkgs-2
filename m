From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Fri, 23 Jul 2021 09:31:20 +0000
Message-ID: <131205.rc675428937@nixpkgs.nixlore.dev>
In-Reply-To: <131205.patch.681758d41588@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev> <131205.patch.681758d41588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#discussion_r675428937
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -205,13 +205,23 @@ rec {
> [...]
>      let     isPath   = v: typeOf v == "path";
>              introSpace = if multiline then "\n${indent}  " else " ";
>              outroSpace = if multiline then "\n${indent}" else " ";
> -    in if   isInt      v then toString v
> +    in if depthLimit != null && depth > depthLimit then
> +      if throwOnDepthLimit then throw "Exceeded maximum eval-depth limit of ${toString depthLimit} while trying to pretty-print with `generators.toPretty'!"
> +      else "<unevaluated>"
> +    else if   isInt      v then toString v

Alignment is off here
