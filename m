From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Tue, 12 Jul 2022 16:34:32 +0000
Message-ID: <181242.rc919182979@nixpkgs.nixlore.dev>
In-Reply-To: <181242.patch.debde0dfbe27@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.patch.debde0dfbe27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r919182979
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
> @@ -139,4 +139,10 @@ self: super: {
> [...]
>    # https://github.com/awakesecurity/spectacle/issues/49
>    spectacle = doDistribute (markUnbroken super.spectacle);
> +
> +  # fails on missing doccheck dependency on ghc < 9.0
> +  autodocodec = dontCheck super.autodocodec;
> +
> +  # test dependency sydtest is broken
> +  cabal2json = dontCheck super.cabal2json;

Can you report the sydtest problem upstream? The author seems to be using nixpkgs so hopefully has some interest in fixing this problem.
