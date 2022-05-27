From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Fri, 27 May 2022 16:08:59 +0000
Message-ID: <170534.rc883753606@nixpkgs.nixlore.dev>
In-Reply-To: <170534.patch.8931b868a26e@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev> <170534.patch.8931b868a26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#discussion_r883753606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
> @@ -16,15 +16,18 @@ rustPlatform.buildRustPackage {
> [...]
> -    # feature analitycs should be opt-in
> -    ./remove-default-feature.patch
> -  ];
> -  cargoSha256 = "sha256-dz+1IQZRSeMEagI2dnOtR3A8prg4UZ2Om0pd1BUhuhE=";
> +  cargoSha256 = "sha256-+q5s/MndKFr8L6x40HYCHGhk5nm8KG8f+Lod9DeR+gQ=";
> +  # this disables japanese search
> +  # the japanese dependency is impure see https://github.com/lindera-morphology/lindera/blob/main/lindera-ipadic/build.rs
> +  DOCS_RS=true;

```suggestion
  DOCS_RS = true;
```
