From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pylama: 7.7.1 -> 8.0.6
Date: Fri, 26 Nov 2021 23:36:59 +0000
Message-ID: <147524.rc757717448@nixpkgs.nixlore.dev>
In-Reply-To: <147524.rc757699393@nixpkgs.nixlore.dev>
References: <147524@nixpkgs.nixlore.dev> <147524.rc757699393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147524#discussion_r757717448
X-GitHub-Login: dotlambda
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

pylint -> isort -> pylama

The FIXMEs are extra requires.
