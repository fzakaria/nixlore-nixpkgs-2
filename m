From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.packages.ghc921.cabal2nix: make dependencies build
Date: Sun, 17 Oct 2021 12:37:50 +0000
Message-ID: <141247.rc730408887@nixpkgs.nixlore.dev>
In-Reply-To: <141247.rc727691624@nixpkgs.nixlore.dev>
References: <141247@nixpkgs.nixlore.dev> <141247.rc727691624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141247#discussion_r730408887
X-GitHub-Login: sternenseemann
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

Partially, still the line ending problem would persist, I think?
