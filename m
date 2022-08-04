From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 01:02:50 +0000
Message-ID: <184395.rc937260125@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937240990@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937240990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937260125
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4501,12 +4501,17 @@ in {
> [...]
>    };
>  
> -  jaxlib-build = callPackage ../development/python-modules/jaxlib {
> +  jaxlib-build = callPackage ../development/python-modules/jaxlib rec {
> +    inherit (pkgs.darwin) cctools;
> +    buildBazelPackage = pkgs.buildBazelPackage.override {
> +      stdenv = pkgs.darwin.apple_sdk_11_0.stdenv;
> +    };

ah I see. yeah I think sticking to a conditional given the unintuitive-ness is a good idea
