From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: let overrideAttrs accept attrset OR function
Date: Thu, 22 Jun 2023 09:36:07 +0000
Message-ID: <239005.rc1238269306@nixpkgs.nixlore.dev>
In-Reply-To: <239005.rc1237123036@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev> <239005.rc1237123036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005#discussion_r1238269306
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -41,7 +41,7 @@ let
>                else x;
>          in
>            makeDerivationExtensible
> -            (self: let super = rattrs self; in super // f self super);
> +            (self: let super = rattrs self; in super // (if builtins.isFunction f0 then f self super else f0));

Probably not worth the cycles.
Functors are fundamentally ambiguous here anyway, so let's just do whatever evaluates ever so slightly faster.

Technically omitting this is a breaking change, but getting functors in here is highly unlikely, as the functions that are actually passed are lambdas in basically every single case I've ever seen.
Grepping for `overrideAttrs [a-z]` in nixpkgs only yields definitions that forward another overriding method, or an occasional `let` binding for syntactic convenience; never something from `makeOverridable` or `callPackage` or whatever.

Just note the breaking change in the commit message, in case someone does have to bisect to find the problem, which I find highly unlikely.
