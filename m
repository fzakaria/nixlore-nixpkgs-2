From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 25 Aug 2020 06:16:59 +0000
Message-ID: <95369.rc476201959@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc476199619@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc476199619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r476201959
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1414,6 +1414,42 @@ self: super: {
> [...]
> +  graphql-engine = (super.graphql-engine.override {
> +     immortal = self.immortal_0_2_2_1;
> +     dependent-map = self.dependent-map_0_2_4_0;
> +     dependent-sum = self.dependent-sum_0_4;
> +     witherable = self.witherable_0_3_2;
> +  }).overrideDerivation(d: rec {
> +     # version in cabal file is invalid
> +     version = "1.3.1-beta1";

Their release versions are different, compared to what is specified in cabal file: https://github.com/hasura/graphql-engine/releases They are also using these versions as `VERSION` env variable during build, so they don't use version in cabal file at all. This gives only one conclusion, that they don't update version in cabal file, and yes consequently we need to patch version, regardless whether is wrong or not.
