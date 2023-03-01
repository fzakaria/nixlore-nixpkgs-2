From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Wed, 01 Mar 2023 21:57:06 +0000
Message-ID: <217243.rc1122339512@nixpkgs.nixlore.dev>
In-Reply-To: <217243.rc1121135982@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.rc1121135982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1122339512
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -314,7 +315,9 @@ else let
>            else "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"
>          );
>      }) // lib.optionalAttrs __structuredAttrs { env = checkedEnv; } // {
> +      # NOTE: keep in sync with trivial-builders.nix#inputDerivation
>        builder = attrs.realBuilder or stdenv.shell;
> +      # NOTE: keep in sync with trivial-builders.nix#inputDerivation

It was disproportionally difficult to share a function to DRY this. `make-derivation.nix` isn't set up to have access to a lot of things. I've resolved it be deleting the extra function, because there's no immediate need and `inputDerivation` has an uncertain future anyway.
