From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 17:00:19 +0000
Message-ID: <165540.rc834533009@nixpkgs.nixlore.dev>
In-Reply-To: <165540.rc834180555@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.rc834180555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834533009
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

I honestly don't know of a good example. The ones in nixpkgs itself aren't actually good either. They're highly specific and/or workarounds.

`unstable` is the best example I know of, only slightly better than `myLib`. I'd call it `pkgsUnstable` though.

I think we need to clarify what are the "acceptable" use cases:
 - end user configurations that are not intended to be included into anything that isn't defined "locally". Here convenience wins over reusability, but it does mean turning configs into modules will be harder.
 - specific features of configuration systems, maybe?
    - for example NixOS defines `noUserModules` to solve quite a NixOS-specific problem (maybe I should have used an internal `specialisations` option instead? I guess that namespace was taken by an `attrsOf`. Is that sufficient reason?
    - is `baseModules` any better?

I'm really trying to like it, but not succeeding.
