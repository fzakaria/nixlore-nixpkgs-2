From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: simplify overriding
Date: Thu, 05 May 2022 01:17:22 +0000
Message-ID: <171586.rc865500941@nixpkgs.nixlore.dev>
In-Reply-To: <171586.rc865493131@nixpkgs.nixlore.dev>
References: <171586@nixpkgs.nixlore.dev> <171586.rc865493131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171586#discussion_r865500941
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -60,93 +60,107 @@ assert runVend != false -> throw "`runVend` has been replaced by `proxyVendor`";
> [...]
> -      export GOPATH="$TMPDIR/go"
> -      cd "${modRoot}"
> -      runHook postConfigure
> -    '';
> +  package = stdenv.mkDerivation (finalAttrs: let
> +    # Create local variables that coerce "null" to the default value for several
> +    # attributes for use in subsequent expressions. This keeps those attributes
> +    # "null" to avoid rebuilds.

That's fair. If this moves forward and this is the general sentiment, I can encode those attributes explicitly as their defaults (e.g. boolean variables are `false` instead of `null`). Thanks for reviewing.
