From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Mon, 10 Oct 2022 18:26:52 +0000
Message-ID: <194207.rc991548359@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc991152912@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc991152912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r991548359
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -16,6 +16,18 @@ let
> [...]
> +      (foldl'
> +        (final: override: pkgs:
> +          let
> +            final' = final pkgs;
> +          in final' // (override.value (pkgs // final')))
> +        (const {}));
> +  };
> +

There's already a function in nixpkgs to compose overlays: `lib.composeExtensions` and `lib.composeManyExtensions`, we should use that instead
