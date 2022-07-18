From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Mon, 18 Jul 2022 18:00:46 +0000
Message-ID: <179489.rc923669613@nixpkgs.nixlore.dev>
In-Reply-To: <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r923669613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
> [...]
>  
> -When using Nix, you will frequently need to download source code and other files from the internet. For this purpose, Nix provides the [_fixed output derivation_](https://nixos.org/manual/nix/stable/#fixed-output-drvs) feature and Nixpkgs provides various functions that implement the actual fetching from various protocols and services.
> +Nixpkgs provides fetchers for different protocols and services. Fetchers are functions that simplify downloading files.
>  
>  ## Caveats
>  
> -Because fixed output derivations are _identified_ by their hash, a common mistake is to update a fetcher's URL or a version parameter, without updating the hash. **This will cause the old contents to be used.** So remember to always invalidate the hash argument.
> +Fetchers create [_fixed output derivations_](https://nixos.org/manual/nix/stable/#fixed-output-drvs) that downloaded files. Later, Nix can reuse the downloaded files via their hash. While the caching improves performance, it can lead to some confusion. For example, consider the following fetcher:

“that downloaded files” sounds weird as well.

“reuse the downloaded files via their hash” this has nothing to do with the hash of downloaded files – the hash is of the output (and also affected by some other attributes passed to the derivation).
