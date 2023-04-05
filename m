From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Wed, 05 Apr 2023 00:46:26 +0000
Message-ID: <224451.rc1157904873@nixpkgs.nixlore.dev>
In-Reply-To: <224451.rc1157863810@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev> <224451.rc1157863810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#discussion_r1157904873
X-GitHub-Login: nviets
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

The reason I bring up private mirrors now is because the switch away from Posit/MRAN removes my ability to plug a snapshot date into generate-r-packages.R. I can edit that file by hand, but default.nix can't be overridden easily since it's defined in the let statement. I'm looking into using [a patch for nixpkgs](https://ertt.ca/nix/patch-nixpkgs/), but that's not ideal.
