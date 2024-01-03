From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 03 Jan 2024 18:12:38 +0000
Message-ID: <234651.rc1440760601@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1440551568@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1440551568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1440760601
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> [...]
> +{
> +  mkLocalDerivation = callPackage ../path/to/local-derivation { };
> +}
> +```
> +
> +:::
> +
> +A wrapper of `lib.extendMkDerivation` around the original definition brings the magical `finalAttrs` to the builder:

> Kind of a nit-pick, but I don't think the documentation should encourage treating fix-points as “magical.” 

Thank you for pointing out! I do hope that such support could be a common practice for all `mkDerivatdon`-like build helpers.

> ```suggestion
> Wrapping the original definition with `lib.extendMkDerivation` requires making the inner function also accept the attrset's fixed-point, called `finalAttrs` here:
> ```

However, it doesn't impose such requirement for the resulting build helper (the whole definition evaluates to a build helper after being called by `callPackage`) to accept a fixed-point function instead of a plain attribute set. Plain attribute set as input argument is also supported, it only adds the the fixed-point argument as an option.

For the definition being wrapped, `finalAttrs` will always be available, but it doesn't mean one need to make additional changes to adopt it.

In addition, `finalAttrs` here is actually the fixed point of the input attribute set of the underlying `stdenv.mkDerivation` (which actually implements such support internally), instead of the fixed point of the input attribute set of the build helper it bases on (`mkDerivationBase`). This is pointed out by Robert here https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209278101

How about this?

```suggestion
Wrapping the original definition with `lib.extendMkDerivation` to make the result build helper also accept the fixed point of the attribute set passing to the underlying `mkDerivation`, named `finalAttrs` here:
```
