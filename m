From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fakedata: Disable test suite
Date: Mon, 29 Nov 2021 00:15:55 +0000
Message-ID: <147768.rc757974089@nixpkgs.nixlore.dev>
In-Reply-To: <147768.patch.c7bbff3f4d37@nixpkgs.nixlore.dev>
References: <147768@nixpkgs.nixlore.dev> <147768.patch.c7bbff3f4d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147768#discussion_r757974089
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -54,6 +54,11 @@ self: super: {
>    ghc-datasize = disableLibraryProfiling super.ghc-datasize;
>    ghc-vis = disableLibraryProfiling super.ghc-vis;
>  
> +  # The test suite for fakedata is failing and packages hedgehog-fakedata and
> +  # fakedata-quickcheck depending on it are transitevely broken so we're
> +  # disabling tests here to make them work.
> +  fakedata = dontCheck super.fakedata;

Can you report these failing test suites upstream (if it makes sense), and put a link in this comment here?

We like to be able to keep track of when we can remove these `dontCheck` overrides.
