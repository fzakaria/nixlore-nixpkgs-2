From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentry-sdk: 1.4.3 -> 1.5.0
Date: Thu, 18 Nov 2021 14:42:54 +0000
Message-ID: <146466.rc752309047@nixpkgs.nixlore.dev>
In-Reply-To: <146466.patch.f56b127d07ef@nixpkgs.nixlore.dev>
References: <146466@nixpkgs.nixlore.dev> <146466.patch.f56b127d07ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146466#discussion_r752309047
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -55,8 +81,11 @@ buildPythonPackage rec {
>    postCheck = "unset NIX_REDIRECTS LD_PRELOAD";
>  
>    # no tests
> -  doCheck = false;
> -  pythonImportsCheck = [ "sentry_sdk" ];
> +  doCheck = true;

`doCheck = !stdenv.isDarwin;`
Tests are broken on darwin.
