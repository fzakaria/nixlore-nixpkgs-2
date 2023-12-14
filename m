From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 14 Dec 2023 10:23:59 +0000
Message-ID: <234651.rc1426526138@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1426001259@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1426001259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1426526138
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -404,4 +405,96 @@ rec {
> [...]
> +    build helper supports such first class recursion like `mkDerivation` does.
> +
> +    the base build helper by changing the input arguments. The choice of the
> +    base build helper must be `finalAttrs`-independent. In most cases,
> +    *getMkDerivationBase* is simply a constant function that returns the base
> +    build helper.
> +
> +    This functions are mainly about defining build helpers (`a == Derivation`),

This function. It refers to `lib.extendMkDerivation`.

It means that it could also take other functions aside from build helpers. Maybe we should remove this paragraph, as there's no relevent use case to extend a function with fixed-point arguments that is not a build helper.
