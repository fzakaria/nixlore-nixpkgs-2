From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Tue, 08 Jun 2021 00:24:42 +0000
Message-ID: <125977.rc647025363@nixpkgs.nixlore.dev>
In-Reply-To: <125977@nixpkgs.nixlore.dev>
References: <125977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125977#discussion_r647025363
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -72,6 +72,10 @@ in {
>          else
>            packages.ghc865Binary;
>        inherit (buildPackages.python3Packages) sphinx;
> +      # Need to use apple's patched xattr until
> +      # https://github.com/xattr/xattr/issues/44 and
> +      # https://github.com/xattr/xattr/issues/55 are solved.
> +      inherit (buildPackages.darwin) xattr;

Do the Linux builds somehow know not to take things from `buildPackages.darwin`?
