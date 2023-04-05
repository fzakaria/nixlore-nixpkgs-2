From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Wed, 05 Apr 2023 03:29:37 +0000
Message-ID: <224451.rc1157983480@nixpkgs.nixlore.dev>
In-Reply-To: <224451.rc1157863810@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev> <224451.rc1157863810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#discussion_r1157983480
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -68,9 +68,10 @@ let
> [...]
>    deriveCran = mkDerive {
> -    mkHomepage = {name, snapshot, ...}: "https://cran.r-project.org/${snapshot}/web/packages/${name}/";
> -    mkUrls = {name, version, snapshot}: [
> -      "https://packagemanager.rstudio.com/cran/${snapshot}/src/contrib/${name}_${version}.tar.gz"
> +    mkHomepage = {name, ...}: "https://cran.r-project.org/web/packages/${name}/";
> +    mkUrls = {name, version}: [
> +      "mirror://cran/${name}_${version}.tar.gz"
> +      "mirror://cran/Archive/${name}/${name}_${version}.tar.gz"

Overall I agree the rPackages tree needs to be easier to override (not in this PR), but your particular use case is not impacted by this. You can edit `generate-r-packages.R` to pull the package index from posit for your selected date, and not touch anything else (i.e., continue pulling the actual package from CRAN). To be clear, you can change line 28 to the following:
```
pkgs <- as.data.table(available.packages("https://packagemanager.rstudio.com/cran/2021-12-01/src/contrib", filters=c("R_version", "OS_type", "duplicates")), method="libcurl")
```
I tested the above, found a bug, and fixed that so it works as expected now. Note though that I don't want to support this use as it breaks the dependence between the R version and the CRAN/BioC releases. Something more sophisticated is needed to move back in time (e.g., https://github.com/TyberiusPrime/nixR).

Finally we should keep the scope of this PR to fixing the posit hash problem so we don't block the next NixOS release.
