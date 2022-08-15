From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 13:52:00 +0000
Message-ID: <177272.rc945762277@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc895115121@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc895115121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945762277
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -117,6 +116,16 @@ let
>    showLicense = showLicenseOrSourceType;
>    showSourceType = showLicenseOrSourceType;
>  
> +  hasWarning = attrs: (attrs.meta.issues or []) != [];
> +
> +  ignoreWarningsDefaultPredicate = x: builtins.elem (getName x) (config.ignoreWarningsPackages or []);
> +  ignoreWarningsPredicate = x: (config.ignoreWarningsPredicate or ignoreWarningsDefaultPredicate) x;

> Turns out getName already exists. getNameAndVersion would be more appropriate anyway.

I'm tending more towards not matching on the version, as this is not a sensible default in all contexts (see https://github.com/NixOS/nixpkgs/pull/177272#discussion_r895011652 above). But if I match on the `pname` only, this would require handling of packages that don't have that attribute set. Currently I just ignore them, but I'd like to have `pname` as a requirement for setting a warning to some package.
