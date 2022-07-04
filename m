From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list cmakeFlags
Date: Mon, 04 Jul 2022 21:51:12 +0000
Message-ID: <180067.rc913276757@nixpkgs.nixlore.dev>
In-Reply-To: <180067.patch.3173c3b6b61c@nixpkgs.nixlore.dev>
References: <180067@nixpkgs.nixlore.dev> <180067.patch.3173c3b6b61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180067#discussion_r913276757
X-GitHub-Login: jtojnar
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

The indentation here is weird – almost looks like it belongs to the else branch.
