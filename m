From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Sat, 26 Feb 2022 23:34:29 +0000
Message-ID: <161985.rc815366576@nixpkgs.nixlore.dev>
In-Reply-To: <161985.patch.c8c1d1da9d67@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev> <161985.patch.c8c1d1da9d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#discussion_r815366576
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -51,6 +51,12 @@
>  , buildFlags ? ""
>  , buildFlagsArray ? ""
>  
> +# string or list of strings used to filter out packages
> +, excludedPackages ? ""
> +
> +# string or list of strings used to determine packages to build
> +, subPackages ? ""

Please explain why `excludedPackages` and `subPackages` need to be explicity included here (and in `go-packages`)?

Your commit message says:
> I had to read the implementation to figure out how to use {excluded,sub}Packages which
should have been documented better to begin with. This would be better to have in
the manual, but this is at least better than before.

But doesn't give a technical reason for them to be here?

They shouldn't be added just for documentation and you have also added/updated them in the go docs so the reason stated in the commit message is no longer valid?

If there isn't a technical reason they should be removed.
