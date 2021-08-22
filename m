From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hasura-graphql-engine: add Lassulus as maintainer for additional packages
Date: Sun, 22 Aug 2021 17:42:17 +0000
Message-ID: <135164.rc693534205@nixpkgs.nixlore.dev>
In-Reply-To: <135164.rc693432416@nixpkgs.nixlore.dev>
References: <135164@nixpkgs.nixlore.dev> <135164.rc693432416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135164#discussion_r693534205
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1302,6 +1302,17 @@ self: super: {
> [...]
> +    hspec-discover = dontCheck super.hspec-discover_2_8_3;
> +  });
> +  hasura-ekg-json = super.hasura-ekg-json.overrideScope (self: super: {
> +    ekg-core = self.hasura-ekg-core;
> +    hspec = dontCheck self.hspec_2_8_3;
> +    hspec-core = dontCheck self.hspec-core_2_8_3;
> +    hspec-discover = dontCheck super.hspec-discover_2_8_3;
> +  });

I would have taken the first solution. Since I don't think we need to export any of the dependencies?
