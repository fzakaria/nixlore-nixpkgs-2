From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Fix ghostscript and html output, add X11 support
Date: Thu, 23 Mar 2023 16:45:21 +0000
Message-ID: <222750.rc1146480925@nixpkgs.nixlore.dev>
In-Reply-To: <222750.patch.ee4ed757274f@nixpkgs.nixlore.dev>
References: <222750@nixpkgs.nixlore.dev> <222750.patch.ee4ed757274f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222750#discussion_r1146480925
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
> @@ -47,36 +49,47 @@ stdenv.mkDerivation rec {
> [...]
>      "gl_cv_func_signbit=yes"
>    ];
>  
> +  preConfigure = if enableGhostscript then ''
> +    configureFlagsArray=(
> +      --with-appresdir="$out/lib/X11/app-defaults"
> +    )
> +  '' else null;

> preConfigure = if ... then ... else ... is intentional, as using lib.optionalString causes mass rebuild and using $(out) in configureFlags did not work as intended.

Instead of using `$(out)` (which relies on `make` expansion) you can use `${placeholder "out"}` to have `nix` expand that for you. That way you should be able to avoid `preConfigure`. WDYT?
