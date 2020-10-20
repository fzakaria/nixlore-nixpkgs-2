From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskellPackages.hindent: unbreak by fetching more recent source
Date: Tue, 20 Oct 2020 07:23:41 +0000
Message-ID: <101082.rc508266684@nixpkgs.nixlore.dev>
In-Reply-To: <101082.rc508146239@nixpkgs.nixlore.dev>
References: <101082@nixpkgs.nixlore.dev> <101082.rc508146239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101082#discussion_r508266684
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

@cdepillabout I tried the patch way, but after picking more than 3 prs from GitHub which are all necessary to fix this I gave up because there are still more changes required to fix hindent.

The last upload on hackage was on 2019-06-28T08:35:20Z so there are quite some changes compared to `master` unfortunately...
