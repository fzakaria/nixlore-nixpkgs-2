From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Tue, 04 Apr 2023 23:36:31 +0000
Message-ID: <224451.rc1157863810@nixpkgs.nixlore.dev>
In-Reply-To: <224451.patch.3e6b47a0073e@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev> <224451.patch.3e6b47a0073e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#discussion_r1157863810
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

Could we add native support for configurable mirrors? That would help me plug in my private and posit mirrors. The current default.nix buries deriveCran inside the let statement, which makes it awkward to patch or override. Some options:
1) We could add native support by exposing an argument
2) We could move deriveCran (and the other derive tools) outside the let so they're easy to override
3) We could write something like derivePrivate to extend the package set
