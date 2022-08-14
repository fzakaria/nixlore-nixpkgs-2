From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Sun, 14 Aug 2022 06:25:42 +0000
Message-ID: <175649.rc945235933@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r945235933
X-GitHub-Login: roberth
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

I don't think these functions should be considered "private", as suggested by the underscore, because other shared code needs them too. Setup hooks come to mind.

Could you remove the underscore and add them to `ssec-stdenv-functions` in the manual?
