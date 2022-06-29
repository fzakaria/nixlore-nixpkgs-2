From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Wed, 29 Jun 2022 08:11:50 +0000
Message-ID: <179489.rc909331037@nixpkgs.nixlore.dev>
In-Reply-To: <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r909331037
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
> [...]
> +  url = "http://www.example.org/hello-1.1.tar.gz";
> +  sha256 = "";
> +};
> +```
> +
> +Hash mismatches generate an error message containing the correct sha256.
> +
> +A similar problem arises when changing a fetcher's implementation. Changes may cause a fixed output derivation to fail. Failures can go undetected if the output of the derivation already exists in the nix store or cache. The [`invalidateFetcherByDrvHash`](#tester-invalidateFetcherByDrvHash) function helps prevent this. It uses the derivation hash in the output's name to invalidate the cache.

This last sentence is also missing important context. Admittedly this wasn't very clear in the current version either, but we're talking about running fixed output derivations for the purpose of testing, why that is tricky and what the solution is.
