From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Wed, 01 Mar 2023 04:42:37 +0000
Message-ID: <217243.rc1121135982@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1121135982
X-GitHub-Login: DavHau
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

What's the reason for duplicating the code? Would it have performance impacts to factor it out and maintain it in a single place?
