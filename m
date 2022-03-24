From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 11:00:40 +0000
Message-ID: <165540.rc834180555@nixpkgs.nixlore.dev>
In-Reply-To: <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834180555
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,74 @@ rec {
> [...]
> -            description = "Arguments passed to each module.";
> +            # Only render documentation once at the root of the option tree,
> +            # not for all individual submodules.
> +            internal = prefix != [];
> +            example = literalExpression ''
> +              {
> +                unstable = import nixpkgs {};
> +                myLib = { addOne = x: x + 1; };

This is actually an antipattern. It works for "split configuration" but is a bad idea for reusable modules.
It's better than `lib.extend` by virtue of being slightly more composable, but still vulnerable to name collisions.
The most robust method of using "libraries" is to import them directly into the lexical scope: `let myLib = import ./myLlib; in .....`. The root values in file imports _are cached_, so there's no loss of performance. Function invocations are not, so we need an alternative place to memoize those and internal options fit that purpose, without the risk of name collisions or organic accumulation of "utils" junk libraries.
