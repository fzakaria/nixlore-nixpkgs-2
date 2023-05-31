From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: 2.3.0 -> 2.4.0
Date: Wed, 31 May 2023 21:13:51 +0000
Message-ID: <235249.rc1212321855@nixpkgs.nixlore.dev>
In-Reply-To: <235249.patch.21ede7b3b94c@nixpkgs.nixlore.dev>
References: <235249@nixpkgs.nixlore.dev> <235249.patch.21ede7b3b94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235249#discussion_r1212321855
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
> @@ -35,7 +35,7 @@ let
>  
>      outputHashAlgo = "sha256";
>      outputHashMode = "recursive";
> -    outputHash = "sha256-wnnoyaO1QndAYrqmYu1fO6OJrP1NQs8IX4uh37dVntY=";
> +    outputHash = "sha256-ZGWTK665wIX/Biz4JDrbaU4EZNqT7Q8o6DSpziUd/SM=";
>    };
>  in
>  stdenv.mkDerivation {

How about taking the opportunity to "upgrade" the derivation and use the `finalAttrs` pattern ?

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Cheers.
