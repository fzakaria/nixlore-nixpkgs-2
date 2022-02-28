From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Mon, 28 Feb 2022 02:09:40 +0000
Message-ID: <161985.rc815537327@nixpkgs.nixlore.dev>
In-Reply-To: <161985.rc815366576@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev> <161985.rc815366576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#discussion_r815537327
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

No, please remove them. There are others that are not explicitly included and some were only added to allow us to reject them during evals.
