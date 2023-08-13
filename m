From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Sun, 13 Aug 2023 18:10:05 +0000
Message-ID: <240498.rc1292834682@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1281614372@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1281614372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1292834682
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -54,3 +54,52 @@ for your specific card(s).
> [...]
> +
> +1. Include a new `cudaPackages_<major>_<minor>` package set in `pkgs/top-level/all-packages.nix`.
> +
> +   - NOTE: Changing the default CUDA package set should occur in a separate PR, allowing time for additional testing.
> +
> +2. Successfully build the closure of the new package set, updating `pkgs/development/compilers/cudatoolkit/redist/overrides.nix` as needed. Below are some common failures:
> +
> +   - Unable to find headers when configuration or building: missing dependency on a `dev` output

That's true, but I feel it's a good heuristic. Looking at the changes in d990c03ed934056291dc3d79d00eb52a2189968d, is there something you'd recommend rewording specifically?
