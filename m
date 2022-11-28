From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocsolver: init at (WIP)
Date: Mon, 28 Nov 2022 11:25:08 +0000
Message-ID: <202705.rc1033424794@nixpkgs.nixlore.dev>
In-Reply-To: <202705.rc1033005773@nixpkgs.nixlore.dev>
References: <202705@nixpkgs.nixlore.dev> <202705.rc1033005773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202705#discussion_r1033424794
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

How would that happen?
The rocm-\<ver> tag can only point to a single commit and that commit of `rocblas` is either 2.45.0 or 2.44.0 but not both.

As far as I understand, a rocm release packages all of the packages at a specific commit – fixed by the rocm-\<ver> tag – and this rocm release is tested at AMD and then released as packages and source on GitHub.
So, the tested configuration is using the rocm-\<ver> tag of all repos.
If we package rocm-5.3.3 of `miopen`, we should also package rocm-5.3.3 of `rocblas`, no matter what the repoVersion is.
