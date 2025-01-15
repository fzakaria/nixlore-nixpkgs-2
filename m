From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 17:23:32 +0000
Message-ID: <234651.rc1917067300@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916804872@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916804872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1917067300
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

> That is one of the two hard things in computer science 😆 The idea of calling it an "attribute overlay" comes from `overrideAttrs`, which now accepts an extension (overlay) that would be applied to the attribute set passing to `mkDerivation`.

Yes absolutely. 🙂 The term "attribute overlay" was (I thought) about the two-arity function of the form `final: inner: { ... result ... }`. I'm searching for a term for the inner function, `inner: result` or `{ ... }: result`, that distinguishes it from the encompassing one.

> I think this requirement would hold only when inheritFunctionArgs = true. Functions with attribute-set-like set patterns without ellipsis still show their arguments via lib.functionArgs.

I tried experimenting with this in practice, and I think that's not the case. The ellipsis is required not because of the function args but because the function called with derivation construction args.

Here's my test case:

```diff
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -66,13 +66,12 @@ let

   test-extendMkDerivation =
     let
-      mkLocalDerivation = lib.extendMkDerivation { } pkgs.stdenv.mkDerivation (
+      mkLocalDerivation = lib.extendMkDerivation { inheritFunctionArgs = false; } pkgs.stdenv.mkDerivation (
         finalAttrs:
         {
           preferLocalBuild ? true,
           allowSubstitute ? false,
-          ...
-        }@args:
+        }:
         {
           inherit preferLocalBuild allowSubstitute;
         }
```

The test `nix-build -A tests.overriding` now fails to evaluate with this:

```
       error: function 'anonymous lambda' called with unexpected argument 'version'
       at /home/philip/Code/github.com/philiptaron/nixpkgs/master/pkgs/test/overriding.nix:71:9:
           70|         finalAttrs:
           71|         {
             |         ^
           72|           preferLocalBuild ? true,
```

So you can see that it _must_ accept all the attributes that are passed to the derivation initially, such as `version`, `pname`, `src`, etc.

The function arg stuff is absolutely fine with no ellipsis; but due to the usecase, the actual callers are not.
