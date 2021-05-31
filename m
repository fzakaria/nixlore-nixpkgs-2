From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Mon, 31 May 2021 06:57:54 +0000
Message-ID: <124999.rc642255293@nixpkgs.nixlore.dev>
In-Reply-To: <124999.rc642160044@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev> <124999.rc642160044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#discussion_r642255293
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -106,7 +106,7 @@ symlinkJoin {
>  
>    '' + (lib.optionalString (stdenv.targetPlatform.isDarwin && !isGhcjs && !stdenv.targetPlatform.isiOS) ''
>      # Work around a linker limit in macOS Sierra (see generic-builder.nix):
> -    local packageConfDir="$out/lib/${ghc.name}/package.conf.d";
> +    local packageConfDir="${libDir}/package.conf.d";

Haha. I've done a `s#$out/lib/${ghc.name}#${libDir}#` and obviously it found another instance.

I think it is safe, because it looks coherent, but becuase it is inside a special case for darwin, I think a review by someone using ghc on darwin will be appreciated.
