From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: init 2.7.1; migrate to cudaPackages
Date: Fri, 24 Feb 2023 20:55:07 +0000
Message-ID: <217410.rc1117635347@nixpkgs.nixlore.dev>
In-Reply-To: <217410.rc1117503413@nixpkgs.nixlore.dev>
References: <217410@nixpkgs.nixlore.dev> <217410.rc1117503413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217410#discussion_r1117635347
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36653,18 +36653,18 @@ with pkgs;
> [...]
> +    cudaSupport = true;
> +    rocmSupport = false;
>    };
>  
> -  magma-hip = magma.override {
> -    useCUDA = false;
> -    useROCM = true;
> +  magma-hip = magma_2_6_2.override {

AMD won't work with anything newer than 2.6.2 right now so we need to have them stay on that :(
(this PR changes the default to 2.7.1)
