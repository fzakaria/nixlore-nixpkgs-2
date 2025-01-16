From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 16 Jan 2025 18:25:55 +0000
Message-ID: <234651.rc1919006636@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916804872@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916804872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1919006636
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -730,4 +732,198 @@ rec {
> [...]
> +    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`)
> +
> +    `mkDerivationBase`
> +    : Base build helper, the `mkDerivation`-like build helper to extend
> +
> +    `attrsOverlay`
> +    : An overlay of attribute set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs).
> +    : It is the implementation detail of the result build helper.

I'm not in love with `extendArgs`, since it's not clear to me whose args they are. I like `extendDrvArgs` better, but I think that `extendDrv` is just as good.

The naming scheme for all the other arguments is "[imperative verb phrase](https://www.grammarly.com/blog/parts-of-speech/imperative-verbs/)". So "[construct](https://en.wiktionary.org/wiki/construct#Verb)", "[transform](https://en.wiktionary.org/wiki/transform#Verb)", and "[extend](https://en.wiktionary.org/wiki/extend#Verb)" are all words that, if you write them out with the name of the function, make sense like this:

"[extendMkDerivation], construct [the] derivation with this!"
"[extendMkDerivation], transform [the] derivation with this!"
"[extendMkDerivation], extend [the] derivation with this!"
"[extendMkDerivation], inherit [the] function args [of the derivation constructor]!"

What's in square brackets is the implied subject and object.

So that should bias us towards towards "exclude" or "remove" rather than "excluded" or "removed", I think. What do you think about "excludeDrvArgNames"? It's a little wordy, but I think it both fits the pattern and is clear about the sort of thing it expects.
