From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Wed, 26 Aug 2020 20:35:20 +0000
Message-ID: <95369.rc477573249@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc476197894@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc476197894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r477573249
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1414,6 +1414,42 @@ self: super: {
> [...]
> +
> +  # Needed by Hasura  1.3.1
> +  dependent-map_0_2_4_0 = super.dependent-map_0_2_4_0.override {
> +    dependent-sum = self.dependent-sum_0_4;
> +  };
> +
> +  # Hasura 1.3.1
> +  graphql-engine = (super.graphql-engine.override {

I am sorry, that I didn‘t realize this before. But I agree, that it would be better to do those overrides directly at the point where you you include the modules. Sorry, that I didn‘t know.
