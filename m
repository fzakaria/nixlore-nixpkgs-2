From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 28 Sep 2020 23:28:21 +0000
Message-ID: <95831.rc496290095@nixpkgs.nixlore.dev>
In-Reply-To: <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r496290095
X-GitHub-Login: jonringer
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

Personally, I prefer having the "default" attr being the one more likely to be used. If this will almost always be prefered over `rstudio-server`, then I would just make the packages be:
```
rstudio-server
rstudio-server-unwrapped
```
instead

But that's just my personal preference
