From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocsolver: init at (WIP)
Date: Mon, 28 Nov 2022 11:04:10 +0000
Message-ID: <202705.rc1033405544@nixpkgs.nixlore.dev>
In-Reply-To: <202705.rc1033005773@nixpkgs.nixlore.dev>
References: <202705@nixpkgs.nixlore.dev> <202705.rc1033005773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202705#discussion_r1033405544
X-GitHub-Login: Flakebi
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

> It is also possible for the repo to update it's source without updating the rocm version.

I think it’s fine if we only package rocm versions in nixpkgs and ignore the repoVersion.
If there are changes to the repoVersion, we probably shouldn’t package them anyway but wait for the next rocm release that contains them so that the rocm version of all packages is in sync.
