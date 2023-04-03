From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Mon, 03 Apr 2023 18:01:19 +0000
Message-ID: <217243.rc1156282938@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1156282938
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -577,14 +609,37 @@ lib.extendDerivation
> [...]
>     # derivation (e.g., in assertions).
> -   passthru)
> -  (derivation (derivationArg // lib.optionalAttrs envIsExportable checkedEnv));
> +   // passthru)
> +  (
> +      (
> +        if __cleanAttrs == true
> +        then builtins.intersectAttrs { version = null; } drvAttrs

Why is version propagated? I guess it's somewhat important and stable enough. Should definitely be a comment here
