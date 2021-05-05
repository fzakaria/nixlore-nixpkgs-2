From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: provide a better error message when "imports" contains a list
Date: Wed, 05 May 2021 01:24:43 +0000
Message-ID: <114955.rc626205097@nixpkgs.nixlore.dev>
In-Reply-To: <114955.patch.810c9c6a0ea9@nixpkgs.nixlore.dev>
References: <114955@nixpkgs.nixlore.dev> <114955.patch.810c9c6a0ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114955#discussion_r626205097
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -186,8 +187,12 @@ rec {
> [...]
>        # Like unifyModuleSyntax, but also imports paths and calls functions if necessary
>        loadModule = args: fallbackFile: fallbackKey: m:
> +        let defs = [{ file = fallbackFile; value = m; }];
> +        in
>          if isFunction m || isAttrs m then
>            unifyModuleSyntax fallbackFile fallbackKey (applyIfFunction fallbackKey m args)
> +        else if isList m then
> +          throw "Module imports can't be nested lists. Perhaps you meant to remove one level of lists? Definitions: ${showDefs defs}"

The outer `let in` actually has a cost to Nix, even if `defs` isn't evaluated. So to improve that you should move the definition of `defs` to the `isList` case instead.
