From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 15 Oct 2021 04:55:10 +0000
Message-ID: <139887.rc729522292@nixpkgs.nixlore.dev>
In-Reply-To: <139887.rc729521403@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.rc729521403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r729522292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27473,9 +27473,7 @@ with pkgs;
>    rsclock = callPackage ../applications/misc/rsclock { };
>  
>    rstudio = libsForQt5.callPackage ../applications/editors/rstudio {
> -    boost = boost166;
> -    llvmPackages = llvmPackages_7;
> -    jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
> +    jdk = jdk8;

It seems they use jdk 11 on at least 1 distro:

https://github.com/rstudio/rstudio/blob/e8b6af6a9e501c9071a6fcdd2f58be8b913cb77a/dependencies/linux/install-dependencies-focal#L76
