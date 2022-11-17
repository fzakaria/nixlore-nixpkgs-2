From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 17 Nov 2022 21:14:47 +0000
Message-ID: <175649.rc1025739216@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc945235933@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc945235933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1025739216
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -174,6 +199,63 @@ addToSearchPath() {
> [...]
> +#
> +# This is useful in generic setup code, which must (for now) support
> +# both derivations with and without __structuredAttrs true, so the
> +# variable may be an array or a space-separated string.
> +#
> +# Expressions for individual packages should simply switch to array
> +# syntax when they switch to setting __structuredAttrs = true.
> +_prepend() {

How about renaming them to
prependToVar
appendToVar
