From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cvxpy: 1.1.11 -> 1.1.12
Date: Mon, 12 Apr 2021 17:02:38 +0000
Message-ID: <119225.rc611803922@nixpkgs.nixlore.dev>
In-Reply-To: <119225.rc611792563@nixpkgs.nixlore.dev>
References: <119225@nixpkgs.nixlore.dev> <119225.rc611792563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119225#discussion_r611803922
X-GitHub-Login: drewrisinger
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

Ah, didn't know there was one built-in to GCC. Thanks, I'll fix that.
