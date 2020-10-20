From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskellPackages.hindent: unbreak by fetching more recent source
Date: Tue, 20 Oct 2020 07:40:48 +0000
Message-ID: <101082.rc508276735@nixpkgs.nixlore.dev>
In-Reply-To: <101082.rc508146239@nixpkgs.nixlore.dev>
References: <101082@nixpkgs.nixlore.dev> <101082.rc508146239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101082#discussion_r508276735
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -630,14 +630,21 @@ self: super: {
> [...]
>    hindent = (overrideCabal super.hindent (drv: {
> +    # 2020-10-19: needs MonadFail fix, see https://github.com/mihaimaruseac/hindent/issues/570
> +    src = pkgs.fetchFromGitHub {
> +      owner = "mihaimaruseac";
> +      repo = "hindent";
> +      rev = "085417feebf6f24ec211a05eee6f28c3d7cc1caf";
> +      sha256 = "0336k34549ni3faz43fp5bpbgx85v6v4fjcincylwggwylfnnill";
> +    };

As long as everything has been merged into `master`, you should be able to use a URL like the following:

https://github.com/mihaimaruseac/hindent/compare/5.3.1...75e6f1038dfbbe8ebd9481a5df51586b780a4e74.patch

This generates a patch file between two arbitrary commits/branches/tags.  Is it possible to use something like this to get all the commits you need?
