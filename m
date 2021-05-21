From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Fri, 21 May 2021 05:52:04 +0000
Message-ID: <122586.rc636653104@nixpkgs.nixlore.dev>
In-Reply-To: <122586.rc636568201@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev> <122586.rc636568201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#discussion_r636653104
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -417,6 +417,14 @@ stdenv.mkDerivation ({
> [...]
>    inherit configureFlags;
>  
> +  # Note: the options here must be always added, regardless of whether the
> +  # package specifies `hardeningDisable`.
> +  hardeningDisable = lib.optionals (args ? hardeningDisable) hardeningDisable
> +    ++ lib.optional (ghc.isHaLVM or false) "all"
> +    # Static libraries fails to build if Nix forcibly adds `-pie` to the linker
> +    # flags: it conflicts with `-r` and `-no-pie` added by GHC (see ghc/ghc#19580).

It seems that by default Nix adds `-pie` to the linker flags, while GHC adds `-r -no-pie` which have the opposite meaning and so the linking fails. Adding `hardeningDisable = [ "pie" ]` prevent Nix from adding `-pie`: the option has a negative meaning.
