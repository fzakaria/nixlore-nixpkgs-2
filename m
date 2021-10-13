From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.packages.ghc921.cabal2nix: make dependencies build
Date: Wed, 13 Oct 2021 04:35:06 +0000
Message-ID: <141247.rc727691624@nixpkgs.nixlore.dev>
In-Reply-To: <141247.patch.42af463cbbfc@nixpkgs.nixlore.dev>
References: <141247@nixpkgs.nixlore.dev> <141247.patch.42af463cbbfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141247#discussion_r727691624
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> @@ -145,8 +157,50 @@ self: super: {
> [...]
> +        sha256 = "0xrn1gv6b2n76522pk2nfp4z69kvp14l2zpif2f8zzz6cwcrx9w8";
> +      })
> +    ];
> +    # acrobatics to make the patch apply
> +    prePatch = ''
> +      find . -type f | xargs -L 1 ${pkgs.buildPackages.dos2unix}/bin/dos2unix
> +    '';
> +    editedCabalFile = null;

nonblocking: could you have used `excludes = ["*.cabal"]` here like I did in https://github.com/NixOS/nixpkgs/blob/f2dde7b3ebe6d0c0989f382acf9eb0f46af16e85/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix#L190-L191?
