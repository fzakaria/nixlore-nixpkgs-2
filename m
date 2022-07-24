From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.3.20220406 -> 9.5.20220921
Date: Sun, 24 Jul 2022 12:30:59 +0000
Message-ID: <179184.rc928250566@nixpkgs.nixlore.dev>
In-Reply-To: <179184.patch.821d5866755e@nixpkgs.nixlore.dev>
References: <179184@nixpkgs.nixlore.dev> <179184.patch.821d5866755e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179184#discussion_r928250566
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -42,7 +44,10 @@ let
>        enableExecutableProfiling = false;
>        enableLibraryProfiling = false;
>        enableSharedExecutables = false;
> -      enableSharedLibraries = false;
> +      # Usually necessary to build e.g. QuickCheck (required by hadrian).
> +      # This binary GHC built on Alpine is statically linked and can't produce
> +      # shared libraries.
> +      enableSharedLibraries = self.ghc.name != "ghc-binary-musl-9.2.2";

Good news, we can likely drop this when [!8699](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/8699) is merged and backported to `ghc-9.4`.
