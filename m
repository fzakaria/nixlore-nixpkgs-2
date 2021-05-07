From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cxxfilt: fix on darwin
Date: Fri, 07 May 2021 22:57:43 +0000
Message-ID: <122124.rc628594329@nixpkgs.nixlore.dev>
In-Reply-To: <122124.rc628592050@nixpkgs.nixlore.dev>
References: <122124@nixpkgs.nixlore.dev> <122124.rc628592050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122124#discussion_r628594329
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cxxfilt/default.nix b/pkgs/development/python-modules/cxxfilt/default.nix
> @@ -12,9 +13,11 @@ buildPythonPackage rec {
>      sha256 = "ef6810e76d16c95c11b96371e2d8eefd1d270ec03f9bcd07590e8dcc2c69e92b";
>    };
>  
> -  postPatch = ''
> +  postPatch = let
> +    soext = if stdenv.isDarwin then ".dylib" else ".so";

aha! thanks
