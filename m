From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocsolver: init at (WIP)
Date: Mon, 28 Nov 2022 09:10:17 +0000
Message-ID: <202705.rc1033285534@nixpkgs.nixlore.dev>
In-Reply-To: <202705.rc1033005773@nixpkgs.nixlore.dev>
References: <202705@nixpkgs.nixlore.dev> <202705.rc1033005773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202705#discussion_r1033285534
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsolver/default.nix b/pkgs/development/libraries/rocsolver/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +assert buildTests -> gtest != null;
> +assert buildBenchmarks -> gbenchmark != null;
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "rocsolver";
> +  repoVersion = "3.19.0";
> +  rocmVersion = "5.3.3";
> +  version = "${finalAttrs.repoVersion}-${finalAttrs.rocmVersion}";

It is also possible for the repo to update it's source without updating the rocm version.
