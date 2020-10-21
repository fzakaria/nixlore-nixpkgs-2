From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskellPackages.hindent: unbreak by fetching more recent source
Date: Wed, 21 Oct 2020 06:23:46 +0000
Message-ID: <101082.rc509017447@nixpkgs.nixlore.dev>
In-Reply-To: <101082.rc508146239@nixpkgs.nixlore.dev>
References: <101082@nixpkgs.nixlore.dev> <101082.rc508146239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101082#discussion_r509017447
X-GitHub-Login: markus1189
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

Great tip, I tried that but for some reason the downloaded patch from GitHub for the correct range does not work due to a line being changed twice and leading to patch rejections.

I manually fixed the patch and added it to the patches folder.

Thanks for the hints!
