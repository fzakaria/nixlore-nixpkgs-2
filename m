From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Fri, 21 May 2021 01:04:40 +0000
Message-ID: <122586.rc636568201@nixpkgs.nixlore.dev>
In-Reply-To: <122586.patch.b41732dbab3a@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev> <122586.patch.b41732dbab3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#discussion_r636568201
X-GitHub-Login: cdepillabout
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

Can you turn `ghc/ghc#19580` into an actual link to the GHC issue tracker?

------------------------------------------------------

Also, I don't quite understand the combination of the comment here with the code.

The comment says: `Static libraries fails to build if Nix forcibly adds `-pie` to the linker flags`.  But then the code does appear to add `pie` to `hardeningDisable`?
