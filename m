From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiohttp: 3.7.4.post0 -> 3.8.0
Date: Fri, 12 Nov 2021 15:09:47 +0000
Message-ID: <145602.rc748363486@nixpkgs.nixlore.dev>
In-Reply-To: <145602.rc748122595@nixpkgs.nixlore.dev>
References: <145602@nixpkgs.nixlore.dev> <145602.rc748122595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145602#discussion_r748363486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -58,14 +72,20 @@ buildPythonPackage rec {
> [...]
>      "test_cookiejar"
>    ] ++ lib.optionals stdenv.isDarwin [
>      "test_addresses"  # https://github.com/aio-libs/aiohttp/issues/3572, remove >= v4.0.0
>      "test_close"
>    ];
>  
> +  disabledTestPaths = [
> +    "test_proxy_functional.py" # FIXME package proxy.py

Yes
