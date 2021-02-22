From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 22 Feb 2021 16:30:22 +0000
Message-ID: <95831.rc580393191@nixpkgs.nixlore.dev>
In-Reply-To: <95831.rc496290095@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.rc496290095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r580393191
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15943,6 +15943,16 @@ in
> [...]
> +  rstudioServerWrapper = libsForQt5.callPackage ../development/r-modules/wrapper-rstudio-server.nix {
> +    recommendedPackages = with rPackages; [
> +      boot class cluster codetools foreign KernSmooth lattice MASS
> +      Matrix mgcv nlme nnet rpart spatial survival
> +    ];
> +    # Override this attribute to register additional libraries.
> +    packages = [];
> +  };

I think for consistency with the normal rstudio package we should keep this as is, but if we could get the rstudio maintainers on board I would be happy to switch
