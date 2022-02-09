From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 09 Feb 2022 11:43:05 +0000
Message-ID: <119942.rc802573480@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc801056683@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc801056683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r802573480
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -9,8 +9,72 @@ let
>      # to build it. This is a bit confusing for cross compilation.
>      inherit (stdenv) hostPlatform;
>    };
> +
> +  makeOverlayable = mkDerivationSimple:
> +    fnOrAttrs:
> +      if builtins.isFunction fnOrAttrs

I've considered it, but
 - this is performance sensitive code
 - functors are for "objects" that double as a function, usually for compatibility reasons. I don't expect these to be used here
 - it is more of a breaking change, as someone may already be using this to turn a package into a functor, in which case the functor _must not_ be invoked
 - it doesn't add new functionality. An eta expansion of the functor is enough to make it work: `mkDerivation (finalAttrs: functorObj finalAttrs)`
