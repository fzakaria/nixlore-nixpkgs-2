From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Wed, 29 Jun 2022 19:24:41 +0000
Message-ID: <179489.rc910322658@nixpkgs.nixlore.dev>
In-Reply-To: <179489.rc909331037@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.rc909331037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r910322658
X-GitHub-Login: thornycrackers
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

What about:


> A similar problem arises while testing changes to a fetcher's implementation. If the output of the derivation already exists in the nix store or cache, test failures can go undetected. The invalidateFetcherByDrvHash function helps prevent reusing cached derivations. 

Readers can follow the link to dive into the function's details.
