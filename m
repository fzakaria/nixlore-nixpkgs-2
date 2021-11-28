From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pylama: 7.7.1 -> 8.0.6
Date: Sun, 28 Nov 2021 02:48:08 +0000
Message-ID: <147524.rc757835044@nixpkgs.nixlore.dev>
In-Reply-To: <147524.rc757699393@nixpkgs.nixlore.dev>
References: <147524@nixpkgs.nixlore.dev> <147524.rc757699393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147524#discussion_r757835044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
> @@ -1,34 +1,66 @@
> [...]
>  
> -  # tries to mess with the file system
> -  doCheck = false;
> +  disabledTests = [
> +    "test_pylint" # infinite recursion
> +    "test_quotes" # FIXME package pylama-quotes
> +    "test_radon" # FIXME package radon
> +  ];

We could move the tests to passthru.tests to break the infinite recursion. It is always good to test package which cause mass rebuilds indepth.
