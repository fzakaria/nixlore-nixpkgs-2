From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list cmakeFlags
Date: Tue, 05 Jul 2022 00:39:16 +0000
Message-ID: <180067.rc913307831@nixpkgs.nixlore.dev>
In-Reply-To: <180067.rc913276757@nixpkgs.nixlore.dev>
References: <180067@nixpkgs.nixlore.dev> <180067.rc913276757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180067#discussion_r913307831
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -330,6 +330,20 @@ else let
>          ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"
>          ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
>  
> +      cmakeFlags = let inherit (lib) optionals; in
> +        (/**/ if lib.isString cmakeFlags then lib.warn "String 'cmakeFlags' is deprecated and will be removed in release 23.05. Please use a list of strings. Derivation name: ${derivationArg.name}, file: ${pos.file or "unknown file"}" [cmakeFlags]
> +         else if cmakeFlags == null      then lib.warn "Null 'cmakeFlags' is deprecated and will be removed in release 23.05. Please use a empty list instead '[]'. Derivation name: ${derivationArg.name}, file: ${pos.file or "unknown file"}" []
> +         else                                 cmakeFlags)
> +          ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) (

> Also luckily everyone uses monospace fonts for programming

There's a good chance that they aren't if they noticed it :P
