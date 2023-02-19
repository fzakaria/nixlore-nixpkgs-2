From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.espial: Use latest on GitHub (0.0.16) to unbreak
Date: Sun, 19 Feb 2023 02:30:42 +0000
Message-ID: <217010.rc1111138379@nixpkgs.nixlore.dev>
In-Reply-To: <217010.patch.b5b5a192108e@nixpkgs.nixlore.dev>
References: <217010@nixpkgs.nixlore.dev> <217010.patch.b5b5a192108e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217010#discussion_r1111138379
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1260,10 +1260,13 @@ self: super: {
> [...]
> -    excludes = ["package.yaml" "stack.yaml" "stack.yaml.lock"];
> +  espial = overrideCabal (drv: {
> +    src = pkgs.fetchFromGitHub {
> +      owner = "jonschoning";
> +      repo = "espial";
> +      rev = "6654213418461df7addac8a1bc2d271c23cf82cb";
> +      sha256 = "sha256-JXuk3d92/dnyL6d7LQDARD/U4nDw2vUCvpLgGrprB10=";
> +    };

We generally prefer applying patches, rather than overriding the source, since patches will (likely) break when a new version is released to Hackage.  When we override the source, we may forget about the override and end up many versions behind.

Would it be possible to get to the latest version with a patch file?  Also, could you create an issue on the repo asking for a Hackage release?
