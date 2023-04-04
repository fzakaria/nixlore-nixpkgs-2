From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Tue, 04 Apr 2023 23:37:37 +0000
Message-ID: <224451.rc1157864291@nixpkgs.nixlore.dev>
In-Reply-To: <224451.patch.3e6b47a0073e@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev> <224451.patch.3e6b47a0073e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#discussion_r1157864291
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -12,13 +11,11 @@ if ("release" %in% biocVersion$BiocStatus) {
> [...]
> -dates <- stream_in(url("https://packagemanager.rstudio.com/__api__/repos/2/transaction-dates"), verbose = FALSE)
> -snapshotDate <- as.Date(dates[nrow(dates), "alias"])
> 
>  mirrorUrls <- list( bioc=paste0("http://bioconductor.statistik.tu-dortmund.de/packages/", biocVersion, "/bioc/src/contrib/")
>                    , "bioc-annotation"=paste0("http://bioconductor.statistik.tu-dortmund.de/packages/", biocVersion, "/data/annotation/src/contrib/")
>                    , "bioc-experiment"=paste0("http://bioconductor.statistik.tu-dortmund.de/packages/", biocVersion, "/data/experiment/src/contrib/")
> -                  , cran=paste0("https://packagemanager.rstudio.com/cran/", snapshotDate, "/src/contrib/")
> +                  , cran=paste0("https://cran.r-project.org/src/contrib/")

Again, an argument or parameter would be nice to DIY mirrors.
