From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cvxpy: 1.1.11 -> 1.1.12
Date: Mon, 12 Apr 2021 16:46:12 +0000
Message-ID: <119225.rc611792563@nixpkgs.nixlore.dev>
In-Reply-To: <119225@nixpkgs.nixlore.dev>
References: <119225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119225#discussion_r611792563
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1652,7 +1652,9 @@ in {
>  
>    cvxopt = callPackage ../development/python-modules/cvxopt { };
>  
> -  cvxpy = callPackage ../development/python-modules/cvxpy { };
> +  cvxpy = callPackage ../development/python-modules/cvxpy {
> +    inherit (pkgs.llvmPackages) openmp;

Does this mean that we're using the clang OpenMP even if the package is built with gcc?
